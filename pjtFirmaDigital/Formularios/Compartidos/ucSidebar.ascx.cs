using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pjtFirmaDigital.Formularios.Compartidos
{
    public partial class ucSidebar : System.Web.UI.UserControl
    {
        public string OpcionActiva { get; set; } = "Bandeja";

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected string GetActiveClass(string opcion)
        {
            return OpcionActiva.Equals(opcion, StringComparison.OrdinalIgnoreCase) ? "active" : "";
        }

        protected string GetSvgColor(string opcion)
        {
            return OpcionActiva.Equals(opcion, StringComparison.OrdinalIgnoreCase) ? "#002147" : "#64748B";
        }

        protected string GetTextColorClass(string opcion)
        {
            return OpcionActiva.Equals(opcion, StringComparison.OrdinalIgnoreCase) ? "dark-text" : "light-text";
        }
    }
}