﻿<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebAppPoliMusicV2.Login" %>

<!DOCTYPE html>

<html lang="es" xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="theme-color" content="#060A14" />
    <meta name="description" content="PoliMusic - Inicia sesión para acceder a tu biblioteca de música." />
    <title>PoliMusic &middot; Iniciar sesión</title>
    <link rel="stylesheet" href="css/Site.css" />
</head>
<body>
    <main class="auth">

        <div class="auth-brand">
            <a class="brand" href="Login.aspx" aria-label="PoliMusic, inicio de sesión">
                <span class="brand-mark" aria-hidden="true">
                    <svg viewBox="0 0 24 24" focusable="false"><path d="M12 3v10.55A4 4 0 1 0 14 17V7h4V3h-6z" /></svg>
                </span>
                <span class="brand-text">Poli<span>Music</span></span>
            </a>
            <p class="auth-tagline">Tu música, tu biblioteca</p>
        </div>

        <form id="formLogin" runat="server" class="card auth-card">
            <h1 class="auth-title">Iniciar sesión</h1>
            <p class="auth-sub">Ingresa tus credenciales para entrar a tu biblioteca.</p>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-error" role="alert" />

            <label class="field">
                <span class="field-label">Usuario</span>
                <asp:TextBox ID="txtLogin" runat="server" CssClass="input" placeholder="nombre.apellido" autocomplete="username" />
            </label>

            <label class="field">
                <span class="field-label">Contrase&ntilde;a</span>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input" placeholder="Tu contrase&ntilde;a" autocomplete="current-password" />
            </label>

            <asp:Button ID="btnLogin" runat="server" Text="Entrar" CssClass="btn btn-primary btn-block" OnClick="BtnLogin_Click" />

            <div class="auth-foot">
                <span>&iquest;No tienes cuenta?</span>
                <asp:LinkButton ID="LinkButtonNewUser" runat="server" CssClass="btn-link" OnClick="LinkButtonNewUser_Click">Registrar usuario</asp:LinkButton>
            </div>
        </form>

    </main>
</body>
</html>
