<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Materia.aspx.cs" Inherits="Practica6_Bran.Materia" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>CRUD Materia</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

</head>

<body>

<form id="form1" runat="server">

<div class="container mt-4">

<h2>Crud materias</h2>

<asp:SqlDataSource ID="SqlDataSource1" runat="server"
ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
SelectCommand="SELECT * FROM Materia"
InsertCommand="INSERT INTO Materia VALUES(@CodigoMateria,@NombreMateria,@UV,@Prerequisitos)"
UpdateCommand="UPDATE Materia SET NombreMateria=@NombreMateria,UV=@UV,Prerequisitos=@Prerequisitos WHERE CodigoMateria=@CodigoMateria"
DeleteCommand="DELETE FROM Materia WHERE CodigoMateria=@CodigoMateria">

</asp:SqlDataSource>

<asp:ListView ID="ListView1" runat="server"
DataSourceID="SqlDataSource1"
DataKeyNames="CodigoMateria"
InsertItemPosition="LastItem">

<LayoutTemplate>

<table class="table table-striped table-bordered">

<tr>
<th>Código</th>
<th>Nombre</th>
<th>UV</th>
<th>Prerequisitos</th>
<th>Acciones</th>
</tr>

<tr runat="server" id="itemPlaceholder"></tr>

</table>

</LayoutTemplate>

<ItemTemplate>

<tr>

<td><%# Eval("CodigoMateria") %></td>
<td><%# Eval("NombreMateria") %></td>
<td><%# Eval("UV") %></td>
<td><%# Eval("Prerequisitos") %></td>

<td>
<asp:Button ID="btnEdit" runat="server" Text="Editar" CommandName="Edit" CssClass="btn btn-warning btn-sm"/>
<asp:Button ID="btnDelete" runat="server" Text="Eliminar" CommandName="Delete" CssClass="btn btn-danger btn-sm"/>
</td>

</tr>

</ItemTemplate>

<EditItemTemplate>

<tr>

<td><asp:TextBox ID="txtCod" runat="server" Text='<%# Bind("CodigoMateria") %>' /></td>
<td><asp:TextBox ID="txtNom" runat="server" Text='<%# Bind("NombreMateria") %>' /></td>
<td><asp:TextBox ID="txtUV" runat="server" Text='<%# Bind("UV") %>' /></td>
<td><asp:TextBox ID="txtPre" runat="server" Text='<%# Bind("Prerequisitos") %>' /></td>

<td>
<asp:Button ID="btnUpdate" runat="server" Text="Actualizar" CommandName="Update" CssClass="btn btn-success btn-sm"/>
</td>

</tr>

</EditItemTemplate>

<InsertItemTemplate>

<tr>

<td>
<asp:TextBox ID="txtCodigo" runat="server"
Text='<%# Bind("CodigoMateria") %>'
required="required"></asp:TextBox>
</td>

<td>
<asp:TextBox ID="txtNombre" runat="server" Text='<%# Bind("NombreMateria") %>'></asp:TextBox>
</td>

<td>
<asp:TextBox ID="txtUVInsert" runat="server"
Text='<%# Bind("UV") %>'
TextMode="Number"
min="1"
max="10"
required="required"></asp:TextBox>
</td>

<td>
<asp:TextBox ID="txtPreInsert" runat="server" Text='<%# Bind("Prerequisitos") %>'></asp:TextBox>
</td>

<td>
<asp:Button ID="btnInsert" runat="server" Text="Insertar" CommandName="Insert" CssClass="btn btn-primary btn-sm"/>
</td>

</tr>

</InsertItemTemplate>

</asp:ListView>

</div>

</form>

</body>
</html>