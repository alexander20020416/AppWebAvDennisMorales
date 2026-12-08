using System;
using System.Data;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV4
{
    public partial class Song : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindSongs();
            }
        }

        private void BindSongs()
        {
            try
            {
                SoapSongClient client = new SoapSongClient();
                gridViewSong.DataSource = client.Read();
                gridViewSong.DataBind();

                DataSet data = client.ReadDataSet();
                if (data.Tables.Count == 0)
                {
                    gridViewSong1.DataSource = new DataTable();
                }
                else
                {
                    gridViewSong1.DataSource = data.Tables[0];
                }

                gridViewSong1.DataBind();
                lblMessage.Text = "Conexión SOAP exitosa.";
                lblMessage.CssClass = "message success";
            }
            catch (Exception ex)
            {
                gridViewSong.DataSource = null;
                gridViewSong.DataBind();
                gridViewSong1.DataSource = null;
                gridViewSong1.DataBind();
                lblMessage.Text = "No se pudo consultar el servicio SOAP: " + HttpUtility.HtmlEncode(ex.Message);
                lblMessage.CssClass = "message error";
            }
        }

        protected string AudioUrl(object value)
        {
            string path = Convert.ToString(value);
            if (string.IsNullOrWhiteSpace(path))
            {
                return string.Empty;
            }

            path = path.Replace('\\', '/');
            if (path.StartsWith("~/", StringComparison.Ordinal))
            {
                return ResolveUrl(path);
            }

            if (path.StartsWith("/", StringComparison.Ordinal))
            {
                return path;
            }

            return ResolveUrl("~/" + path.TrimStart('/'));
        }
    }
}
