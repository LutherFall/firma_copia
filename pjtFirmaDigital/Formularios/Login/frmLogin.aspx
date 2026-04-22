<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmLogin.aspx.cs" Inherits="pjtFirmaDigital.Formularios.Login.frmLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Login - ZOFRATACNA</title>
    <link href="../../Recursos/CSS/styLogin.css" rel="stylesheet" />
    <script src="../../Recursos/JS/jsLogin.js" defer="defer"></script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-wrapper">
            <div class="decorative-background">
                <div class="gradient-layer"></div>
                <div class="blur-layer"></div>
            </div>

            <div class="main-login-container">
                
                <div class="left-panel">
                    <div class="left-panel-content">
                        <h1 class="brand-title">ZOFRATACNA</h1>
                        <span class="brand-subtitle">PORTAL INSTITUCIONAL</span>
                    </div>

                    <div class="left-panel-footer">
                        <div class="red-line"></div>
                        <h2 class="module-title">Módulo de Control<br />y Gestión SAS</h2>
                        <p class="module-desc">Sistema Integrado de Gestión y Administración para las operaciones institucionales.</p>
                    </div>
                </div>

                <div class="right-panel">
                    <div class="login-form-container">
                        
                        <div class="login-header">
                            <h2>Iniciar Sesión</h2>
                            <p>Ingrese sus credenciales de acceso institucional.</p>
                        </div>

                        <div>
                            <div class="form-group">
                                <label for="txtUsuario">USUARIO</label>
                                <asp:TextBox ID="txtUsuario" runat="server" CssClass="input-control" placeholder="Ingrese su usuario"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <div class="label-row">
                                    <label for="txtPassword">CONTRASEÑA</label>
                                </div>
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="input-control" TextMode="Password" placeholder="**********"></asp:TextBox>
                            </div>

                            <div class="remember-me">
                                <asp:CheckBox ID="chkRememberMe" runat="server" />
                                <label for="chkRememberMe">Mantener sesión iniciada</label>
                            </div>

                            <asp:Button ID="btnIngresar" runat="server" Text="INGRESAR" CssClass="btn-submit" OnClick="btnIngresar_Click" />
                            <asp:Label ID="lblMensaje" runat="server" ForeColor="Red" Font-Size="12px" style="display:block; margin-top: 10px;"></asp:Label>
                        </div>

                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
</html>
