using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Xml;
using System.Xml.Linq;

namespace WebAppPoliMusicV4
{
    public sealed class SoapSongClient
    {
        private const string SoapNamespace = "http://schemas.xmlsoap.org/soap/envelope/";
        private const string ServiceNamespace = "http://tempuri.org/";

        private readonly string endpoint;

        public SoapSongClient()
        {
            endpoint = ConfigurationManager.AppSettings["SongServiceUrl"];
            if (string.IsNullOrWhiteSpace(endpoint))
            {
                throw new ConfigurationErrorsException(
                    "Falta configurar SongServiceUrl en el Web.config del consumidor.");
            }
        }

        public IList<SongItem> Read()
        {
            XElement result = GetResult("Read");
            return result.Descendants()
                .Where(element => element.Name.LocalName == "Song")
                .Select(element => new SongItem
                {
                    Id = ReadInt(element, "Id"),
                    Name = ReadString(element, "Name"),
                    Path = ReadString(element, "Path"),
                    Plays = ReadNullableInt(element, "Plays")
                })
                .ToList();
        }

        public DataSet ReadDataSet()
        {
            XElement result = GetResult("ReadDataSet");
            DataSet data = new DataSet();
            using (XmlReader reader = result.CreateReader())
            {
                data.ReadXml(reader);
            }

            return data;
        }

        private XElement GetResult(string method)
        {
            XDocument response = Invoke(method);
            XElement fault = response.Descendants()
                .FirstOrDefault(element => element.Name.LocalName == "Fault");
            if (fault != null)
            {
                string message = fault.Descendants()
                    .FirstOrDefault(element => element.Name.LocalName == "faultstring")
                    ?.Value;
                throw new InvalidOperationException(
                    string.IsNullOrWhiteSpace(message) ? "El servicio devolvió un error SOAP." : message);
            }

            XElement result = response.Descendants()
                .FirstOrDefault(element => element.Name.LocalName == method + "Result");
            if (result == null)
            {
                throw new InvalidOperationException(
                    "La respuesta SOAP no contiene el resultado esperado para " + method + ".");
            }

            return result;
        }

        private XDocument Invoke(string method)
        {
            string envelope = BuildEnvelope(method);
            byte[] payload = Encoding.UTF8.GetBytes(envelope);
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(endpoint);
            request.Method = "POST";
            request.ContentType = "text/xml; charset=utf-8";
            request.Headers.Add("SOAPAction", "\"" + ServiceNamespace + method + "\"");
            request.Timeout = 15000;
            request.ContentLength = payload.Length;

            using (Stream stream = request.GetRequestStream())
            {
                stream.Write(payload, 0, payload.Length);
            }

            using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
            using (Stream stream = response.GetResponseStream())
            {
                if (stream == null)
                {
                    throw new InvalidOperationException("El servicio SOAP devolvió una respuesta vacía.");
                }

                return XDocument.Load(stream);
            }
        }

        private static string BuildEnvelope(string method)
        {
            MemoryStream stream = new MemoryStream();
            XmlWriterSettings settings = new XmlWriterSettings
            {
                Encoding = Encoding.UTF8,
                OmitXmlDeclaration = false
            };

            using (stream)
            {
                using (XmlWriter writer = XmlWriter.Create(stream, settings))
                {
                    writer.WriteStartDocument();
                    writer.WriteStartElement("soap", "Envelope", SoapNamespace);
                    writer.WriteStartElement("soap", "Body", SoapNamespace);
                    writer.WriteStartElement(method, ServiceNamespace);
                    writer.WriteEndElement();
                    writer.WriteEndElement();
                    writer.WriteEndElement();
                    writer.WriteEndDocument();
                }

                return Encoding.UTF8.GetString(stream.ToArray());
            }
        }

        private static string ReadString(XElement song, string elementName)
        {
            XElement value = song.Elements()
                .FirstOrDefault(element => element.Name.LocalName == elementName);
            return value == null ? string.Empty : value.Value;
        }

        private static int ReadInt(XElement song, string elementName)
        {
            int value;
            return int.TryParse(ReadString(song, elementName), out value) ? value : 0;
        }

        private static int? ReadNullableInt(XElement song, string elementName)
        {
            string text = ReadString(song, elementName);
            if (string.IsNullOrWhiteSpace(text))
            {
                return null;
            }

            int value;
            return int.TryParse(text, out value) ? (int?)value : null;
        }

        public sealed class SongItem
        {
            public int Id { get; set; }
            public string Name { get; set; }
            public string Path { get; set; }
            public int? Plays { get; set; }
        }
    }
}
