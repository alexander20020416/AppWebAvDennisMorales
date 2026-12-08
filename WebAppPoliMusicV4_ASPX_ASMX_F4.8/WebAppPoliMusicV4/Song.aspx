<%@ Page Title="Canciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV4.Song" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="hero">
        <p class="eyebrow">Datos obtenidos mediante SOAP + XML</p>
        <h1>Canciones</h1>
        <p>El primer listado consume el método <code>Read</code>; el segundo consume <code>ReadDataSet</code>.</p>
        <asp:Label ID="lblMessage" runat="server" CssClass="message" />
    </section>

    <section class="panel">
        <h2>Listado de canciones (Read)</h2>
        <asp:GridView ID="gridViewSong" runat="server" AutoGenerateColumns="true"
            CssClass="song-grid" GridLines="None"
            EmptyDataText="El servicio no devolvió canciones." />
    </section>

    <section class="panel">
        <h2>Reproductor (ReadDataSet)</h2>
        <asp:GridView ID="gridViewSong1" runat="server" AutoGenerateColumns="False"
            DataKeyNames="ID_SONG" CssClass="song-grid" GridLines="None"
            EmptyDataText="El servicio no devolvió canciones.">
            <Columns>
                <asp:BoundField DataField="ID_SONG" HeaderText="Id" />
                <asp:BoundField DataField="SONG_NAME" HeaderText="Song Name" />
                <asp:TemplateField HeaderText="Song File">
                    <ItemTemplate>
                        <audio controls="controls" preload="none" src='<%# HttpUtility.HtmlAttributeEncode(AudioUrl(Eval("SONG_PATH"))) %>'>
                            El navegador no admite el elemento de audio.
                        </audio>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="PLAYS" HeaderText="Plays" />
            </Columns>
        </asp:GridView>
    </section>
</asp:Content>
