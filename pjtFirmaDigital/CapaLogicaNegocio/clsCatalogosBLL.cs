using System;
using System.Collections.Generic;
using pjtFirmaDigital.CapaEntidades;
using pjtFirmaDigital.CapaAccesoDatos;

namespace pjtFirmaDigital.CapaLogicaNegocio
{
    public class clsCatalogosBLL
    {
        private clsCatalogosDAL objCatalogosDAL = new clsCatalogosDAL();

        public List<clsMaestro> ListarMaestroPorTipo(string StrTipo)
        {
            return objCatalogosDAL.ListarMaestroPorTipo(StrTipo);
        }

        public List<clsEmpleadoActivo> ListarEmpleadosActivos()
        {
            return objCatalogosDAL.ListarEmpleadosActivos();
        }
    }
}