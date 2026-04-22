using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using pjtFirmaDigital.CapaEntidades;

namespace pjtFirmaDigital.CapaAccesoDatos
{
    public class clsCatalogosDAL
    {
        public List<clsMaestro> ListarMaestroPorTipo(string StrTipo)
        {
            List<clsMaestro> lstMaestro = new List<clsMaestro>();
            using (SqlConnection cnn = new SqlConnection(clsConexionBD.CadenaFirmaDigital()))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT Codigo, Descripcion FROM FIR_Maestro WHERE Tipo = @Tipo AND Activo = 1 ORDER BY Orden ASC", cnn))
                {
                    cmd.CommandType = CommandType.Text;
                    cmd.Parameters.AddWithValue("@Tipo", StrTipo);
                    cnn.Open();
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            lstMaestro.Add(new clsMaestro
                            {
                                StrCodigo = dr["Codigo"].ToString(),
                                StrDescripcion = dr["Descripcion"].ToString()
                            });
                        }
                    }
                }
            }
            return lstMaestro;
        }

        public List<clsEmpleadoActivo> ListarEmpleadosActivos()
        {
            List<clsEmpleadoActivo> lstEmpleados = new List<clsEmpleadoActivo>();
            // Conectamos directamente a la base de datos Administracion para evitar errores de vistas cruzadas en Azure SQL
            using (SqlConnection cnn = new SqlConnection(clsConexionBD.CadenaAdministracion()))
            {
                string strSql = @"SELECT 
                                    e.IDEmpleado, 
                                    e.LoginUsuario, 
                                    (e.Apellido + ', ' + e.Nombre) AS NombreUsuario, 
                                    c.NombreCargo AS Cargo, 
                                    u.NombreUnidad AS UnidadOrganica, 
                                    e.IdRol 
                                  FROM ADM_Empleado e
                                  INNER JOIN ADM_UnidadOrganica u ON e.IDUnidadOrganica = u.IDUnidadOrganica
                                  INNER JOIN ADM_Cargo c ON e.IDCargo = c.IDCargo
                                  WHERE e.ActivoAsist = 1";

                using (SqlCommand cmd = new SqlCommand(strSql, cnn))
                {
                    cmd.CommandType = CommandType.Text;
                    cnn.Open();
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            lstEmpleados.Add(new clsEmpleadoActivo
                            {
                                IntIDEmpleado = Convert.ToInt32(dr["IDEmpleado"]),
                                StrLoginUsuario = dr["LoginUsuario"].ToString(),
                                StrNombreUsuario = dr["NombreUsuario"].ToString(),
                                StrCargo = dr["Cargo"].ToString(),
                                StrUnidadOrganica = dr["UnidadOrganica"].ToString(),
                                IntIdRol = dr["IdRol"] != DBNull.Value ? Convert.ToInt32(dr["IdRol"]) : 0
                            });
                        }
                    }
                }
            }
            return lstEmpleados;
        }
    }
}