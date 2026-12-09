namespace WebAppPoliMusicV4.Models
{
    public class SongModel
    {
        // La definición de esta clase debe ser la misma que se colocó en los pasos
        // anteriores, cuando se creó la WebAPI
        public int IdSong { get; set; }
        public string SongName { get; set; }
        public string SongPath { get; set; }
        public int? Plays { get; set; }
    }
}
