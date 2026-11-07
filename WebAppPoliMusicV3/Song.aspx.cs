using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV3
{
    public partial class Song : System.Web.UI.Page
    {
        string strConnString = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                ShowUserInformation();
                BindSongList();
            }
        }

        /// <summary>
        /// Muestra el nombre del usuario autenticado en la cabecera del listado.
        /// </summary>
        private void ShowUserInformation()
        {
            EntityLayer.PoliMusicV3.User user = Session[EntityLayer.PoliMusicV3.Util.Constants.USER] as EntityLayer.PoliMusicV3.User;

            if (user != null && !string.IsNullOrEmpty(user.UserName))
            {
                lblUserName.Text = HttpUtility.HtmlEncode(user.UserName);
                return;
            }

            lblUserName.Text = HttpUtility.HtmlEncode(User.Identity.Name);
        }

        /// <summary>
        /// Consulta la BLL (que a su vez llama a la DAL) y enlaza las canciones al GridView.
        /// </summary>
        private void BindSongList()
        {
            try
            {
                DataTable dtSong = new BLL.PoliMusicV3.Song(strConnString).Read();

                gvSongs.DataSource = dtSong;
                gvSongs.DataBind();

                int totalSongs = 0;
                int totalPlays = 0;

                if (dtSong != null)
                {
                    totalSongs = dtSong.Rows.Count;
                    foreach (DataRow row in dtSong.Rows)
                    {
                        if (row["PLAYS"] != DBNull.Value)
                        {
                            totalPlays += Convert.ToInt32(row["PLAYS"]);
                        }
                    }
                }

                lblTotalSongs.Text = totalSongs.ToString();
                lblTotalPlays.Text = totalPlays.ToString();
                lblMessage.Text = totalSongs == 0
                    ? "No se encontraron canciones."
                    : totalSongs + " canción(es) encontrada(s).";
            }
            catch (Exception ex)
            {
                gvSongs.DataSource = null;
                gvSongs.DataBind();

                lblTotalSongs.Text = "0";
                lblTotalPlays.Text = "0";
                lblMessage.Text = "No se pudo cargar el listado: " + HttpUtility.HtmlEncode(ex.Message);
            }
        }

        #region Helpers usados desde el diseño (Song.aspx)

        /// <summary>
        /// Nombre de la cancion escapado para usarlo dentro del HTML.
        /// </summary>
        protected string SongName(object value)
        {
            return HttpUtility.HtmlEncode(Convert.ToString(value));
        }

        /// <summary>
        /// Convierte la ruta guardada en la base (~/songFiles/bensound-dreams.mp3)
        /// en una URL valida para la etiqueta audio.
        /// </summary>
        protected string AudioUrl(object value)
        {
            string path = Convert.ToString(value);

            if (string.IsNullOrEmpty(path))
            {
                return string.Empty;
            }

            path = path.Replace('\\', '/');
            return ResolveUrl(path);
        }

        protected string ArtistText(object value)
        {
            string artist = Convert.ToString(value);

            if (string.IsNullOrEmpty(artist))
            {
                return "Artista desconocido";
            }

            return HttpUtility.HtmlEncode(artist);
        }

        protected string AlbumText(object value)
        {
            string album = Convert.ToString(value);

            if (string.IsNullOrEmpty(album))
            {
                return "Sin álbum";
            }

            return HttpUtility.HtmlEncode(album);
        }

        protected string PlaysText(object value)
        {
            if (value == null || value == DBNull.Value)
            {
                return "0";
            }

            int plays;
            if (!int.TryParse(value.ToString(), out plays))
            {
                return "0";
            }

            return plays.ToString();
        }

        /// <summary>
        /// Primera letra del nombre, usada como portada generica de la cancion.
        /// </summary>
        protected string Initial(object value)
        {
            string text = Convert.ToString(value);

            if (string.IsNullOrEmpty(text))
            {
                return "&#9835;";
            }

            return HttpUtility.HtmlEncode(char.ToUpperInvariant(text[0]).ToString());
        }

        /// <summary>
        /// Devuelve la clase de degradado (pm-cover-1 .. pm-cover-6) que le
        /// corresponde a la fila, para que cada cancion tenga una portada distinta.
        /// </summary>
        protected string CoverClass(int index)
        {
            return "pm-cover-" + ((index % 6) + 1);
        }

        protected string PlayLabel(object name)
        {
            return HttpUtility.HtmlEncode("Reproducir " + Convert.ToString(name));
        }

        #endregion
    }
}
