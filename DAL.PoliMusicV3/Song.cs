using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DAL.PoliMusicV3
{
    public class Song
    {
        private string strConnectionString;
        public Song(string strConnString)
        {
            strConnectionString = strConnString;
        }

        /// <summary>
        /// Devuelve el listado de canciones de [TBL_SONG] junto con los albumes
        /// ([TBL_TRACKLIST] + [TBL_ALBUM]) y los artistas ([TBL_PLAYER] + [TBL_ARTIST])
        /// relacionados con cada cancion.
        /// Se usa OUTER APPLY con STUFF/FOR XML PATH para que una cancion que pertenece
        /// a varios albumes o tiene varios artistas se devuelva en UNA sola fila.
        /// </summary>
        public DataTable Read()
        {
            DataTable dtSong = new DataTable();
            using (SqlConnection con = new SqlConnection(strConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    string sentence = "SELECT [S].[ID_SONG] " +
                        ", [S].[SONG_NAME] " +
                        ", [S].[SONG_PATH] " +
                        ", ISNULL([S].[PLAYS], 0) AS [PLAYS] " +
                        ", ISNULL([A].[ALBUMS], '') AS [ALBUMS] " +
                        ", ISNULL([R].[ARTISTS], '') AS [ARTISTS] " +
                        "FROM [TBL_SONG] AS [S] " +
                        "OUTER APPLY (" +
                            "SELECT STUFF((" +
                                "SELECT DISTINCT ', ' + [AL].[TITLE_ALBUM] " +
                                "FROM [TBL_TRACKLIST] AS [TL] " +
                                "INNER JOIN [TBL_ALBUM] AS [AL] ON [AL].[ID_ALBUM] = [TL].[ID_ALBUM] " +
                                "WHERE [TL].[ID_SONG] = [S].[ID_SONG] " +
                                "FOR XML PATH(''), TYPE).value('.', 'varchar(500)'), 1, 2, '') AS [ALBUMS]" +
                        ") AS [A] " +
                        "OUTER APPLY (" +
                            "SELECT STUFF((" +
                                "SELECT DISTINCT ', ' + [AR].[ARTIST_NAME] + ISNULL(' ' + [AR].[ARTIST_LASTNAME], '') " +
                                "FROM [TBL_PLAYER] AS [PL] " +
                                "INNER JOIN [TBL_ARTIST] AS [AR] ON [AR].[ID_ARTIST] = [PL].[ID_ARTIST] " +
                                "WHERE [PL].[ID_SONG] = [S].[ID_SONG] " +
                                "FOR XML PATH(''), TYPE).value('.', 'varchar(500)'), 1, 2, '') AS [ARTISTS]" +
                        ") AS [R] " +
                        "ORDER BY [S].[SONG_NAME]";
                    cmd.CommandText = sentence;
                    cmd.Connection = con;
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        sda.Fill(dtSong);
                        return dtSong;
                    }
                }
            }
        }
    }
}
