using System;

namespace pjtFirmaDigital.CapaEntidades
{
    public class clsMaestro
    {
        public string StrCodigo { get; set; }
        public string StrDescripcion { get; set; }
    }

    public class clsEmpleadoActivo
    {
        public int IntIDEmpleado { get; set; }
        public string StrLoginUsuario { get; set; }
        public string StrNombreUsuario { get; set; }
        public string StrCargo { get; set; }
        public string StrUnidadOrganica { get; set; }
        public int IntIdRol { get; set; }
    }
}