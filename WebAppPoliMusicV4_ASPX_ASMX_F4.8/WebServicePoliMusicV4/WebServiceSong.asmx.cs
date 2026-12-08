using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.Services;
using WebServicePoliMusicV4.Entities;

namespace WebServicePoliMusicV4
{
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    public class WebServiceSong : WebService
    {
        private static string ConnectionString
        {
            get
            {
                ConnectionStringSettings settings =
                    ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"];
                if (settings == null || string.IsNullOrWhiteSpace(settings.ConnectionString))
                {
                    throw new ConfigurationErrorsException(
                        "Falta configurar BDD_PoliMusicConnectionString en Web.config.");
                }

                return settings.ConnectionString;
            }
        }

        [WebMethod]
        public DataSet ReadDataSet()
        {
            DataSet data = new DataSet();
            using (SqlConnection connection = new SqlConnection(ConnectionString))
            using (SqlCommand command = new SqlCommand(
                "SELECT [ID_SONG], [SONG_NAME], [SONG_PATH], [PLAYS] FROM [TBL_SONG] ORDER BY [ID_SONG]",
                connection))
            using (SqlDataAdapter adapter = new SqlDataAdapter(command))
            {
                adapter.Fill(data);
            }

            return data;
        }

        [WebMethod]
        public List<Song> Read()
        {
            List<Song> songs = new List<Song>();
            using (SqlConnection connection = new SqlConnection(ConnectionString))
            using (SqlCommand command = new SqlCommand(
                "SELECT [ID_SONG], [SONG_NAME], [SONG_PATH], [PLAYS] FROM [TBL_SONG] ORDER BY [ID_SONG]",
                connection))
            {
                connection.Open();
                using (SqlDataReader reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        songs.Add(new Song
                        {
                            Id = reader.GetInt32(0),
                            Name = reader.IsDBNull(1) ? string.Empty : reader.GetString(1),
                            Path = reader.IsDBNull(2) ? string.Empty : reader.GetString(2),
                            Plays = reader.IsDBNull(3) ? (int?)null : reader.GetInt32(3)
                        });
                    }
                }
            }

            return songs;
        }

        [WebMethod]
        public int Create(string name, string path)
        {
            using (SqlConnection connection = new SqlConnection(ConnectionString))
            using (SqlCommand command = new SqlCommand(
                "INSERT INTO [TBL_SONG] ([SONG_NAME], [SONG_PATH]) VALUES (@SONG_NAME, @SONG_PATH)",
                connection))
            {
                command.Parameters.AddWithValue("@SONG_NAME", name ?? string.Empty);
                command.Parameters.AddWithValue("@SONG_PATH", path ?? string.Empty);
                connection.Open();
                return command.ExecuteNonQuery();
            }
        }

        [WebMethod]
        public int Update(int idSong, string name, string path)
        {
            using (SqlConnection connection = new SqlConnection(ConnectionString))
            using (SqlCommand command = new SqlCommand(
                "UPDATE [TBL_SONG] SET [SONG_NAME] = @SONG_NAME, [SONG_PATH] = @SONG_PATH WHERE [ID_SONG] = @ID_SONG",
                connection))
            {
                command.Parameters.AddWithValue("@ID_SONG", idSong);
                command.Parameters.AddWithValue("@SONG_NAME", name ?? string.Empty);
                command.Parameters.AddWithValue("@SONG_PATH", path ?? string.Empty);
                connection.Open();
                return command.ExecuteNonQuery();
            }
        }

        [WebMethod]
        public int Delete(int idSong)
        {
            using (SqlConnection connection = new SqlConnection(ConnectionString))
            using (SqlCommand command = new SqlCommand(
                "DELETE FROM [TBL_SONG] WHERE [ID_SONG] = @ID_SONG", connection))
            {
                command.Parameters.AddWithValue("@ID_SONG", idSong);
                connection.Open();
                return command.ExecuteNonQuery();
            }
        }
    }
}
