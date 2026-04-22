using System;
using System.Configuration;
using System.Data.SqlClient;

namespace pjtFirmaDigital.CapaAccesoDatos
{
    public class clsConexionBD
    {
        public static string CadenaAdministracion()
        {
            return ConfigurationManager.ConnectionStrings["cnsAdministracion"].ConnectionString;
        }
        public static string CadenaFirmaDigital()
        {
            return ConfigurationManager.ConnectionStrings["cnsFirmaDigital"].ConnectionString;
        }
    }
}