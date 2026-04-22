using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using pjtFirmaDigital.CapaEntidades;
using pjtFirmaDigital.CapaLogicaNegocio;

namespace pjtFirmaDigital.Formularios.RegistroDocumentos
{
    public partial class frmRegistroDocumentos : System.Web.UI.Page
    {
        private clsCatalogosBLL objCatalogosBLL = new clsCatalogosBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarTiposDocumento();
                CargarAreasDestino();
            }
        }

        private void CargarTiposDocumento()
        {
            CbxTipoDocumento.DataSource = objCatalogosBLL.ListarMaestroPorTipo("TIPO_DOC");
            CbxTipoDocumento.DataTextField = "StrDescripcion";
            CbxTipoDocumento.DataValueField = "StrCodigo";
            CbxTipoDocumento.DataBind();
            CbxTipoDocumento.Items.Insert(0, new ListItem("-- Seleccione un Tipo --", ""));
        }

        private void CargarAreasDestino()
        {
            CbxAreaDestino.DataSource = objCatalogosBLL.ListarMaestroPorTipo("AREA_DESTINO");
            CbxAreaDestino.DataTextField = "StrDescripcion";
            CbxAreaDestino.DataValueField = "StrCodigo";
            CbxAreaDestino.DataBind();
            CbxAreaDestino.Items.Insert(0, new ListItem("-- Seleccione Área Destino --", ""));
        }

        [WebMethod]
        public static List<clsEmpleadoActivo> ObtenerEmpleados()
        {
            clsCatalogosBLL catBLL = new clsCatalogosBLL();
            return catBLL.ListarEmpleadosActivos();
        }
    }
}