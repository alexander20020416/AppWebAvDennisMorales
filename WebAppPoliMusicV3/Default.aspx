<%@ Page Title="Inicio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebAppPoliMusicV3._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main aria-labelledby="homeTitle">

        <section class="pm-hero pm-hero-home">
            <div class="pm-hero-body">
                <p class="pm-eyebrow">PoliMusic</p>
                <h1 id="homeTitle" class="pm-hero-title">Hola de nuevo</h1>
                <p class="pm-hero-meta">Tu catálogo de música, listo para sonar.</p>
                <p style="margin: 22px 0 0;">
                    <a class="pm-btn pm-btn-primary" runat="server" href="~/Song">Escuchar canciones</a>
                </p>
            </div>
        </section>

        <h2 class="pm-section-title">Explorar</h2>

        <div class="row g-3">

            <div class="col-12 col-sm-6 col-lg-4">
                <a class="pm-card" runat="server" href="~/Song">
                    <div class="pm-card-cover pm-cover-1" aria-hidden="true">&#9835;</div>
                    <h3 class="pm-card-title">Canciones</h3>
                    <p class="pm-card-desc">El listado completo del catálogo, con reproductor integrado.</p>
                </a>
            </div>

            <div class="col-12 col-sm-6 col-lg-4">
                <a class="pm-card" runat="server" href="~/About">
                    <div class="pm-card-cover pm-cover-2" aria-hidden="true">&#9432;</div>
                    <h3 class="pm-card-title">Acerca de</h3>
                    <p class="pm-card-desc">Qué hace esta aplicación y cómo está construida.</p>
                </a>
            </div>

            <div class="col-12 col-sm-6 col-lg-4">
                <a class="pm-card" runat="server" href="~/Contact">
                    <div class="pm-card-cover pm-cover-3" aria-hidden="true">&#9993;</div>
                    <h3 class="pm-card-title">Contacto</h3>
                    <p class="pm-card-desc">Datos de soporte y de contacto del proyecto.</p>
                </a>
            </div>

        </div>

    </main>

</asp:Content>
