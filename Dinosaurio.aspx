<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dinosaurio.aspx.cs" Inherits="Practica6_Bran.Dinosaurio" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>Dinosaurios</title>
</head>

<body>

<form id="form1" runat="server">

<div>

<asp:SqlDataSource ID="SqlDataSource1" runat="server"
ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
SelectCommand="SELECT * FROM Dinosaurio"
InsertCommand="INSERT INTO Dinosaurio (Nombre,PesoLibras,LongitudPies) VALUES (@Nombre,@PesoLibras,@LongitudPies)"
UpdateCommand="UPDATE Dinosaurio SET Nombre=@Nombre,PesoLibras=@PesoLibras,LongitudPies=@LongitudPies WHERE Id=@Id"
DeleteCommand="DELETE FROM Dinosaurio WHERE Id=@Id">

<InsertParameters>
<asp:Parameter Name="Nombre" Type="String" />
<asp:Parameter Name="PesoLibras" Type="Decimal" />
<asp:Parameter Name="LongitudPies" Type="Decimal" />
</InsertParameters>

<UpdateParameters>
<asp:Parameter Name="Nombre" Type="String" />
<asp:Parameter Name="PesoLibras" Type="Decimal" />
<asp:Parameter Name="LongitudPies" Type="Decimal" />
<asp:Parameter Name="Id" Type="Int32" />
</UpdateParameters>

<DeleteParameters>
<asp:Parameter Name="Id" Type="Int32" />
</DeleteParameters>

</asp:SqlDataSource>

<h2>Crud Dinosaurios-Ej 8</h2>

<asp:ListView ID="ListView1" runat="server"
DataSourceID="SqlDataSource1"
DataKeyNames="Id"
InsertItemPosition="LastItem">

<LayoutTemplate>

<table border="1">

<tr>
<th>Nombre</th>
<th>Peso (Libras)</th>
<th>Peso (Kg)</th>
<th>Longitud (Pies)</th>
<th>Longitud (Metros)</th>
<th>Acciones</th>
</tr>

<tr runat="server" id="itemPlaceholder"></tr>

</table>

</LayoutTemplate>

<ItemTemplate>

<tr>

<td><%# Eval("Nombre") %></td>

<td><%# Eval("PesoLibras") %></td>

<td>
<%# String.Format("{0:N2}", Convert.ToDecimal(Eval("PesoLibras")) * 0.453592m) %>
</td>

<td><%# Eval("LongitudPies") %></td>

<td>
<%# String.Format("{0:N2}", Convert.ToDecimal(Eval("LongitudPies")) * 0.3048m) %>
</td>

<td>

<asp:Button ID="btnEditar"
runat="server"
CommandName="Edit"
Text="Editar" />

<asp:Button ID="btnEliminar"
runat="server"
CommandName="Delete"
Text="Eliminar" />

</td>

</tr>

</ItemTemplate>

<EditItemTemplate>

<tr>

<td>
<asp:TextBox ID="txtNombre"
runat="server"
Text='<%# Bind("Nombre") %>' />
</td>

<td>
<asp:TextBox ID="txtPeso"
runat="server"
Text='<%# Bind("PesoLibras") %>' />
</td>

<td>
Calculado
</td>

<td>
<asp:TextBox ID="txtLongitud"
runat="server"
Text='<%# Bind("LongitudPies") %>' />
</td>

<td>
Calculado
</td>

<td>

<asp:Button ID="btnActualizar"
runat="server"
CommandName="Update"
Text="Actualizar" />

<asp:Button ID="btnCancelar"
runat="server"
CommandName="Cancel"
Text="Cancelar" />

</td>

</tr>

</EditItemTemplate>

<InsertItemTemplate>

<tr>

<td>
<asp:TextBox ID="txtNombreInsert"
runat="server"
Text='<%# Bind("Nombre") %>' />
</td>

<td>
<asp:TextBox ID="txtPesoInsert"
runat="server"
Text='<%# Bind("PesoLibras") %>' />
</td>

<td>
Calculado
</td>

<td>
<asp:TextBox ID="txtLongitudInsert"
runat="server"
Text='<%# Bind("LongitudPies") %>' />
</td>

<td>
Calculado
</td>

<td>

<asp:Button ID="btnInsertar"
runat="server"
CommandName="Insert"
Text="Insertar" />

<asp:Button ID="btnCancelarInsert"
runat="server"
CommandName="Cancel"
Text="Cancelar" />

</td>

</tr>

</InsertItemTemplate>

</asp:ListView>

</div>

</form>

</body>
</html>