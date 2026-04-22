using System;
using System.Web.UI;
using pjtFirmaDigital.CapaAccesoDatos;
using pjtFirmaDigital.CapaEntidades;

namespace pjtFirmaDigital.Formularios.Login
{
    public partial class frmLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMensaje.Text = "";
            }
        }
        protected void btnIngresar_Click(object sender, EventArgs e)
        {
            string usuario = txtUsuario.Text.Trim();
            string contraseña = txtPassword.Text.Trim();
            if (string.IsNullOrEmpty(usuario) || string.IsNullOrEmpty(contraseña))
            {
                lblMensaje.Text = "Por favor, ingrese sus credenciales completas.";
                return;
            }
            try
            {
                clsUsuarioDAL objUsuarioDal = new clsUsuarioDAL();
                clsUsuario objUsuario = objUsuarioDal.ValidarEmpleadoLogin(usuario, contraseña);
                if (objUsuario != null)
                {
                    Session["strUsuario"] = objUsuario.strLoginUsuario;
                    Session["strNombreUnidad"] = objUsuario.strNombreUnidad;
                    Session["strNombreCargo"] = objUsuario.strNombreCargo;
                    Response.Redirect("~/Formularios/Bandeja/frmBandeja.aspx", false);
                }
                else
                {
                    lblMensaje.Text = "Usuario o contraseña incorrectos.";
                }
            }
            catch (Exception ex)
            {
                 lblMensaje.Text = "Ocurrió un error en el servidor. Intentelo más tarde.";
                 System.Diagnostics.Debug.WriteLine(ex.Message);
            }
        }
    }
}