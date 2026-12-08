<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebAppPoliMusicV4.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="hero">
        <p class="eyebrow">Laboratorio WebService</p>
        <h1>PoliMusic: canciones por SOAP</h1>
        <p>Este sitio obtiene los datos del catálogo desde el servicio ASMX.</p>
        <a class="button" runat="server" href="~/Song">Abrir canciones</a>
    </section>
</asp:Content>
