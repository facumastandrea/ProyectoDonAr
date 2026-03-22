using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;

namespace WebApp.Controllers
{
    public class LocalidadesController : ApiController
    {
        // GET api/<controller>
        public string Get(string termino, string idProvincia)
        {
            using (ProyectoDonArEntities ent = new ProyectoDonArEntities())
            {
                return JsonConvert.SerializeObject((from l in ent.Localidades
                        where (l.Nombre.Contains(termino) && l.idProvincia.ToString() == idProvincia)
                        select new { l.Nombre, l.idLocalidad } ).Take(10).ToArray());
            }           
        }    
    }
}