<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Principal.aspx.cs" Inherits="WebApp.Principal" %>



<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
<style type="text/css">
    #lnkBajar {
  position: absolute;
  top: 800px;
  left: 50%;
  width: 24px;
  height: 24px;
  margin-left: -12px;
  border-left: 1px solid #fff;
  border-bottom: 1px solid #fff;
  -webkit-transform: rotate(-45deg);
  transform: rotate(-45deg);
  -webkit-animation: sdb05 1.5s infinite;
  animation: sdb05 1.5s infinite;
  box-sizing: border-box;
}
@-webkit-keyframes sdb05 {
  0% {
    -webkit-transform: rotate(-45deg) translate(0, 0);
    opacity: 0;
  }
  50% {
    opacity: 1;
  }
  100% {
    -webkit-transform: rotate(-45deg) translate(-20px, 20px);
    opacity: 0;
  }
}
@keyframes sdb05 {
  0% {
    transform: rotate(-45deg) translate(0, 0);
    opacity: 0;
  }
  50% {
    opacity: 1;
  }
  100% {
    transform: rotate(-45deg) translate(-20px, 20px);
    opacity: 0;
  }
}
</style>
    <link href="Content/detalle.css" rel="stylesheet" />
    <asp:HiddenField ID="hdnUbicaciones" runat="server" />
    <div style="background-image: url('/Imagenes/Generales/ProyectoDonAr.jpg'); background-attachment: fixed; background-repeat: no-repeat; width: 100%; height: 1000px; background-size: 100%;">    
            <a href="#"  id="lnkBajar"></a>
    </div>
      <div style="width: 100%; height: 100%; background-image: url('/Imagenes/bg.png');">
    <div class="mainPortfolio container" id ="divPrincipal">
        <div class="rowPortfolio">
            <div id="myBtnContainer">
                <div id="map" style="width: 100%; height: 350px; border-radius: 5px;"></div>
                <br />
                <button type="button" style="border-radius: 5px; border-style: solid; border-width: 1px; border-color: lightgray" class="btnPortfolio active" onclick="filterSelection('all')">Todos</button>
                <asp:Repeater ID="rptTiposProyectos" runat="server">
                    <ItemTemplate>
                        <button type="button" style="border-radius: 5px; border-style: solid; border-width: 1px; border-color: lightgray" class="btnPortfolio" onclick="filterSelection('<%#Eval("Descripcion") %>')"><%#Eval("Descripcion") %></button>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
        <div class="rowPortfolio">
            <asp:Repeater ID="rptProyectos" runat="server">
                <ItemTemplate>
                    <div class="columnPortfolio <%#Eval("Proyecto.TiposProyecto.Descripcion")%>  idOrg<%#Eval("Proyecto.Organizacione.idOrganizacion")%>">
                        <div class="contentPortfolio" style="display: table-cell; vertical-align: middle; text-align: center; border-radius: 5px; border-style: solid; border-width: 1px; border-color: lightgray">
                            <a href="DetalleProyecto.aspx?idProyecto=<%#Eval("idProyecto") %>">
                                <img class="img-responsive" style="border-radius: 5px; width:250px; height:180px" src="<%#Eval("URL") %>" />
                            </a>
                            <br />
                            <h4 style="font-weight:bolder;"><%#Eval("Proyecto.Nombre") %></h4>
                            <p><%#Eval("Proyecto.Organizacione.Nombre") %></p>
                        </div>
                        <br />
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
          </div>
    <div style="width: 100%; height: 100%; background-image: url('/Imagenes/Generales/exito.jpg');">
        <div class="mainPortfolio container">
            <div style="height:250px"></div>
            <div class="row">
                <asp:Repeater ID="rptCasosExito" runat="server">
                    <ItemTemplate>
                        <div class="columnaPortfolioSinFiltro showPortfolio">
                            <div class="content" style="border: none; display: table-cell; vertical-align: middle; text-align: center; border-radius: 5px;">
                                <a href="DetalleProyecto.aspx?idProyecto=<%#Eval("idProyecto") %>">
                                    <img class="img-circle" src="<%#Eval("URL") %>" width="200px" height="200px" />
                                </a>
                                <br />
                                <br />
                                <h4 style="font-weight:bolder; color:black"><b><%#Eval("Proyecto.Nombre") %></b></h4>
                                <p style="color:black"><%#Eval("Proyecto.Organizacione.Nombre") %></p>
                                <br />
                                <br />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
    <script src="Scripts/Portfolio.js"></script>
    <script>
        function initMap() {
            var myLatlng = { lat: -34.707, lng: -58.396 };
            var map = new google.maps.Map(document.getElementById('map'), {
                zoom: 6,
                center: myLatlng
            });
            var u = jQuery.parseJSON($("#MainContent_hdnUbicaciones").val())
            $.each(u, function (i, val) {
                var marker = new google.maps.Marker({
                    position: { lat: parseInt(val.Latitud), lng: parseInt(val.Longitud) },
                    map: map,
                    title: 'Click to zoom',
                    id: 'idOrg' + val.idOrganizacion.toString()
                });
                marker.addListener('click', function () {
                    if (map.zoom < 10) {
                        map.setZoom(10);
                    }
                    else {
                        map.setZoom(map.zoom * 1.2);
                    }
                    map.setCenter(marker.getPosition());
                    filterSelection(marker.id);
                    $(".btnPortfolio").removeClass("active");
                });
            });
        }

        $("#lnkBajar").click(function () {
            $('html, body').animate({
                scrollTop: $("#divPrincipal").offset().top
            }, 1000);
        });
    </script>
    <script async defer src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAPliukCOBnMfDQbiqY0fMpmeC1ZdeXjN8&callback=initMap"></script>
</asp:Content>
