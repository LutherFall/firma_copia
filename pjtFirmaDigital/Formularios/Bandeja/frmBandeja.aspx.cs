using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pjtFirmaDigital.Formularios.Bandeja
{
    public partial class frmBandeja : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gvDocumentos.DataSource = new List<object>();
                gvDocumentos.DataBind();
            }
        }
    }
}