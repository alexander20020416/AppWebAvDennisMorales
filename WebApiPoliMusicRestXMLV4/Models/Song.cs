namespace WebApiPoliMusicRestXMLV4.Models
{
    public class Song
    {
        public int IdSong { get; set; }
        public string SongName { get; set; }
        public string SongPath { get; set; }
        public int? Plays { get; set; }
    }
}
