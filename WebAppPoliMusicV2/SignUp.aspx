﻿<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="WebAppPoliMusicV2.SignUp" %>

<!DOCTYPE html>

<html lang="es" xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="theme-color" content="#060A14" />
    <meta name="description" content="PoliMusic - Registro de nuevos usuarios." />
    <title>PoliMusic &middot; Crear cuenta</title>
    <link rel="stylesheet" href="css/Site.css" />
</head>
<body>
    <main class="auth">

        <div class="auth-brand">
            <a class="brand" href="Login.aspx" aria-label="PoliMusic, volver al inicio de sesión">
                <span class="brand-mark" aria-hidden="true">
                    <svg viewBox="0 0 24 24" focusable="false"><path d="M12 3v10.55A4 4 0 1 0 14 17V7h4V3h-6z" /></svg>
                </span>
                <span class="brand-text">Poli<span>Music</span></span>
            </a>
            <p class="auth-tagline">Tu música, tu biblioteca</p>
        </div>

        <form id="formLogin" runat="server" class="card auth-card auth-card-wide">
            <h1 class="auth-title">Crear cuenta</h1>
            <p class="auth-sub">Completa tus datos para empezar a escuchar. Los campos con <span class="field-req">*</span> son obligatorios.</p>

            <asp:Panel ID="frmConfirmation" runat="server" Visible="true">
                <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-error" role="alert" />
            </asp:Panel>

            <div class="grid-2">
                <label class="field">
                    <span class="field-label">Usuario <span class="field-req">*</span></span>
                    <asp:TextBox ID="txtUserName" runat="server" CssClass="input" placeholder="nombre.apellido" autocomplete="username" />
                </label>

                <label class="field">
                    <span class="field-label">Email <span class="field-req">*</span></span>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input" placeholder="usuario@epn.edu.ec" autocomplete="email" />
                </label>

                <label class="field">
                    <span class="field-label">Contrase&ntilde;a <span class="field-req">*</span></span>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input" placeholder="M&iacute;nimo 8 caracteres" autocomplete="new-password" />
                </label>

                <label class="field">
                    <span class="field-label">Confirmar contrase&ntilde;a <span class="field-req">*</span></span>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="input" placeholder="Repite tu contrase&ntilde;a" autocomplete="new-password" />
                </label>

                <label class="field">
                    <span class="field-label">Fecha de nacimiento</span>
                    <asp:TextBox ID="txtBirthDate" runat="server" CssClass="input" placeholder="dd/mm/aaaa" />
                    <span class="field-hint">Formato dd/MM/yyyy</span>
                </label>

                <label class="field field-full">
                    <span class="field-label">Foto de perfil</span>
                    <asp:FileUpload ID="fupPhoto" runat="server" CssClass="input" />
                    <span class="field-hint">Opcional. Si no eliges una, se usa la imagen por defecto.</span>
                </label>
            </div>

            <asp:Button ID="btnSumbit" runat="server" Text="Crear cuenta" CssClass="btn btn-primary btn-block" OnClick="btnSumbit_Click" />

            <div class="auth-foot">
                <span>&iquest;Ya tienes cuenta?</span>
                <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Login.aspx" runat="server" CssClass="btn-link">Volver al login</asp:HyperLink>
            </div>
        </form>

    </main>
</body>
</html>
