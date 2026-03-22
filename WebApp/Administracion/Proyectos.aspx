<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Proyectos.aspx.cs" Inherits="WebApp.Administracion.Proyectos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="headContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div style="height: 80px"></div>
    <div class="bodyLogin" style="width: 50%; margin: 0 auto;">
        <div class="form-group">
            <asp:Label runat="server" ID="Label1">Organización:</asp:Label>
            </div>
            <div class="form-group">
                                    <select>
                            <option>Organización de prueba</option>
                        </select>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblNombre">Nombre del proyecto:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtNombre" MaxLength="128"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblDireccion">Tipo:</asp:Label>
            </div>
            <div class="form-group">
                        <select>
                            <option>Club de barrio</option>
                        </select>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblProvincia">Monto deseado:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="TextBox1" MaxLength="128"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="Label3">Id Mercado Pago:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="TextBox2" MaxLength="128"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="Label4">Secret Mercado Pago:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="TextBox3" MaxLength="128"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="lblDescripcion">Descripción:</asp:Label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtDescripcion" MaxLength="4096" TextMode="MultiLine"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" ID="Label2">Galería:</asp:Label>
            <asp:Button runat="server" CssClass="btn" ID="Button1" OnClientClick="return true;" Text="Subir imagenes" />
        </div>
        <div id="map" style="width: 100%; height: 250px; border-radius: 5px;"></div>
        <br />
        <div  class="form-group">
            <asp:Button runat="server" CssClass="btn" ID="btnAltaOrg" OnClientClick="return true;" Text="Alta" />
        </div>
    </div>
</asp:Content>
