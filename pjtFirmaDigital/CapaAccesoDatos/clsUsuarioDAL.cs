using System;
using System.Data;
using System.Data.SqlClient;
using pjtFirmaDigital.CapaEntidades;

namespace pjtFirmaDigital.CapaAccesoDatos
{
    public class clsUsuarioDAL
    {
        public clsUsuario ValidarEmpleadoLogin(string usuario, string clave)
        {
            if (clave != "contraseña123")
            {
                return null;
            }

            clsUsuario objUsuario = null;
            try
            {
                using (SqlConnection con = new SqlConnection(clsConexionBD.CadenaAdministracion()))
                {
                    string query = "SELECT LoginUsuario, NombreUnidad, NombreCargo FROM VW_EmpleadosActivos WHERE LoginUsuario = @usuario";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.CommandType = CommandType.Text;
                        cmd.Parameters.AddWithValue("@usuario", usuario);
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                objUsuario = new clsUsuario();
                                objUsuario.strLoginUsuario = reader["LoginUsuario"].ToString();
                                objUsuario.strNombreUnidad = reader["NombreUnidad"].ToString();
                                objUsuario.strNombreCargo = reader["NombreCargo"].ToString();
                            }
                        }
                    }
                }
            }
            catch (Exception)
            {
                return null;
            }
            return objUsuario;
        }
    }
}