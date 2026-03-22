using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApp.Administracion
{
    public partial class Organizaciones : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            using (ProyectoDonArEntities ent = new ProyectoDonArEntities())
            {
                ddlProvincia.DataSource = ent.Provincias.ToList();
                ddlProvincia.DataValueField = "idProvincia";
                ddlProvincia.DataTextField = "Nombre";
                ddlProvincia.DataBind();
            }
        }



        protected void btnAltaOrg_Click(object sender, EventArgs e)
        {
            Organizacione o = new Organizacione
            {
                Nombre = txtNombre.Text,
                idLocalidad = int.Parse(hdnIdLocalidad.Value),
                Latitud = txtLatitud.Text,
                Longitud = txtLongitud.Text,
                Descripcion = txtDescripcion.Text,
                FechaAlta = DateTime.Now,
                Direccion = txtDireccion.Text
            };
            using (ProyectoDonArEntities ent = new ProyectoDonArEntities())
            {
                ent.Organizaciones.Add(o);
                ent.SaveChanges();
            }
        }
    }
}