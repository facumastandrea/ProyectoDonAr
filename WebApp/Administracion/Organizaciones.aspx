<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Organizaciones.aspx.cs" Inherits="WebApp.Administracion.Organizaciones" EnableViewState="true" ViewStateMode="Enabled" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server" CssClass="form-control">
    <asp:HiddenField runat="server" ID="hdnIdLocalidad" />
    <div style="height: 80px"></div>
    <div class="bodyLogin" style="width: 50%; margin: 0 auto;">
        <div class="form-group">
            <asp:Label runat="server" ID="lblNombre">Nombre:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtNombre" MaxLength="128"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblDireccion">Dirección:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtDireccion" MaxLength="256"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblProvincia">Provincia:</asp:Label>
            <asp:DropDownList runat="server" CssClass="form-control" ID="ddlProvincia" Width="280px"></asp:DropDownList>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblLocalidad">Localidad:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtLocalidad"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblLatitud">Latitud:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtLatitud" MaxLength="64"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblLongitud">Longitud:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtLongitud" MaxLength="64"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblDescripcion">Descripción:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtDescripcion" MaxLength="4096" TextMode="MultiLine"></asp:TextBox>
        </div>
        <div id="map" style="width: 100%; height: 250px; border-radius: 5px;"></div>
        <br />
        <div  class="form-group">
            <asp:Button runat="server" CssClass="btn" ID="btnAltaOrg" OnClick="btnAltaOrg_Click" OnClientClick="return true;" Text="Alta" />
        </div>
    </div>

    <script src="../Scripts/jquery-ui.js"></script>
    <script type="text/javascript">
        var map;
        var markers = [];
        function placeMarker(location) {
            var marker = new google.maps.Marker({
                position: location,
                map: map
            });

            $('#MainContent_txtLatitud').val(location.lat());
            $('#MainContent_txtLongitud').val(location.lng());

            deleteAll();

            markers.push(marker);
        }

        function deleteAll() {
            setMapOnAll(null);
            markers = [];
        }

        function setMapOnAll(map) {
            for (var i = 0; i < markers.length; i++) {
                markers[i].setMap(map);
            }
        }

        function initMap() {
            var myLatlng = { lat: -34.707, lng: -58.396 };
            map = new google.maps.Map(document.getElementById('map'), {
                zoom: 4,
                center: myLatlng
            });
            google.maps.event.addListener(map, 'click', function (event) {
                placeMarker(event.latLng);
            });
            //var u = jQuery.parseJSON($("#MainContent_hdnUbicaciones").val())
            //$.each(u, function (i, val) {
            //    var marker = new google.maps.Marker({
            //        position: { lat: parseInt(val.Latitud), lng: parseInt(val.Longitud) },
            //        map: map,
            //        title: 'Click to zoom',
            //        id: 'idOrg' + val.idOrganizacion.toString()
            //    });
            //    marker.addListener('click', function () {
            //        if (map.zoom < 10) {
            //            map.setZoom(10);
            //        }
            //        else {
            //            map.setZoom(map.zoom * 1.2);
            //        } 
            //        map.setCenter(marker.getPosition());
            //        filterSelection(marker.id);
            //        $(".btnPortfolio").removeClass("active");
            //    });
            //});            
        }



        $(document).ready(function () {
            $(function () {
                $("#MainContent_txtLocalidad").autocomplete({
                    source: function (request, response) {
                        $.ajax({
                            url: "/api/Localidades?termino=" + request.term + "&idProvincia=" + $("#MainContent_ddlProvincia").val(),
                            type: "GET",
                            contentType: "application/json; charset=utf-8",
                            dataFilter: function (data) { return data; },
                            success: function (data) {
                                data = jQuery.parseJSON(data);
                                response($.map(data, function (item) {
                                    //item here is a string value coming from server.
                                    return {
                                        label: item.Nombre,
                                        value: item.Nombre,
                                        idLocalidad: item.idLocalidad
                                    }
                                }))
                            }
                        });
                    },
                    select: function (event, ui) {
                        // prevent autocomplete from updating the textbox
                        event.preventDefault();
                        $(this).val(ui.item.label);
                        $("#MainContent_hdnIdLocalidad").val(ui.item.idLocalidad);
                    }
                });
            });
        });
    </script>
    <script async defer src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAPliukCOBnMfDQbiqY0fMpmeC1ZdeXjN8&callback=initMap"></script>
</asp:Content>

