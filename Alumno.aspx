<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Alumno.aspx.cs" Inherits="Practica6_Bran.Alumno" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>CRUD Alumno</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

</head>
<body>

<form id="form1" runat="server">

<div class="container mt-4">

<h2>Crud alummnos</h2>

<asp:SqlDataSource ID="SqlDataSource1" runat="server"
ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
SelectCommand="SELECT * FROM Alumno"
InsertCommand="INSERT INTO Alumno VALUES(@CodigoAlumno,@PrimerNombre,@SegundoNombre,@PrimerApellido,@SegundoApellido,@Edad,@Direccion)"
UpdateCommand="UPDATE Alumno SET PrimerNombre=@PrimerNombre,SegundoNombre=@SegundoNombre,PrimerApellido=@PrimerApellido,SegundoApellido=@SegundoApellido,Edad=@Edad,Direccion=@Direccion WHERE CodigoAlumno=@CodigoAlumno"
DeleteCommand="DELETE FROM Alumno WHERE CodigoAlumno=@CodigoAlumno">

<InsertParameters>
<asp:Parameter Name="CodigoAlumno" />
<asp:Parameter Name="PrimerNombre" />
<asp:Parameter Name="SegundoNombre" />
<asp:Parameter Name="PrimerApellido" />
<asp:Parameter Name="SegundoApellido" />
<asp:Parameter Name="Edad" />
<asp:Parameter Name="Direccion" />
</InsertParameters>

<UpdateParameters>
<asp:Parameter Name="CodigoAlumno" />
<asp:Parameter Name="PrimerNombre" />
<asp:Parameter Name="SegundoNombre" />
<asp:Parameter Name="PrimerApellido" />
<asp:Parameter Name="SegundoApellido" />
<asp:Parameter Name="Edad" />
<asp:Parameter Name="Direccion" />
</UpdateParameters>

<DeleteParameters>
<asp:Parameter Name="CodigoAlumno" />
</DeleteParameters>

</asp:SqlDataSource>

<asp:ListView ID="ListView1" runat="server"
DataSourceID="SqlDataSource1"
DataKeyNames="CodigoAlumno"
InsertItemPosition="LastItem">

<LayoutTemplate>

<table class="table table-bordered table-hover">

<tr>
<th>Código</th>
<th>Primer Nombre</th>
<th>Segundo Nombre</th>
<th>Primer Apellido</th>
<th>Segundo Apellido</th>
<th>Edad</th>
<th>Dirección</th>
<th>Acciones</th>
</tr>

<tr runat="server" id="itemPlaceholder"></tr>

</table>

</LayoutTemplate>

<ItemTemplate>

<tr>
<td><%# Eval("CodigoAlumno") %></td>
<td><%# Eval("PrimerNombre") %></td>
<td><%# Eval("SegundoNombre") %></td>
<td><%# Eval("PrimerApellido") %></td>
<td><%# Eval("SegundoApellido") %></td>
<td><%# Eval("Edad") %></td>
<td><%# Eval("Direccion") %></td>

<td>
<asp:Button ID="btnEdit" runat="server" Text="Editar" CommandName="Edit" CssClass="btn btn-warning btn-sm"/>
<asp:Button ID="btnDelete" runat="server" Text="Eliminar" CommandName="Delete" CssClass="btn btn-danger btn-sm"/>
</td>

</tr>

</ItemTemplate>

<EditItemTemplate>

<tr>

<td><asp:TextBox ID="txtCod" runat="server" Text='<%# Bind("CodigoAlumno") %>' /></td>
<td><asp:TextBox ID="txtP1" runat="server" Text='<%# Bind("PrimerNombre") %>' /></td>
<td><asp:TextBox ID="txtP2" runat="server" Text='<%# Bind("SegundoNombre") %>' /></td>
<td><asp:TextBox ID="txtA1" runat="server" Text='<%# Bind("PrimerApellido") %>' /></td>
<td><asp:TextBox ID="txtA2" runat="server" Text='<%# Bind("SegundoApellido") %>' /></td>
<td><asp:TextBox ID="txtEdad" runat="server" Text='<%# Bind("Edad") %>' /></td>
<td><asp:TextBox ID="txtDir" runat="server" Text='<%# Bind("Direccion") %>' /></td>

<td>
<asp:Button ID="btnUpdate" runat="server" Text="Actualizar" CommandName="Update" CssClass="btn btn-success btn-sm"/>
<asp:Button ID="btnCancel" runat="server" Text="Cancelar" CommandName="Cancel" CssClass="btn btn-secondary btn-sm"/>
</td>

</tr>

</EditItemTemplate>

<InsertItemTemplate>

<tr>

<td>
<asp:TextBox ID="txtCodigo" runat="server"
Text='<%# Bind("CodigoAlumno") %>'
required="required"></asp:TextBox>
</td>

<td><asp:TextBox ID="txtNom1" runat="server" Text='<%# Bind("PrimerNombre") %>'></asp:TextBox></td>

<td><asp:TextBox ID="txtNom2" runat="server" Text='<%# Bind("SegundoNombre") %>'></asp:TextBox></td>

<td><asp:TextBox ID="txtAp1" runat="server" Text='<%# Bind("PrimerApellido") %>'></asp:TextBox></td>

<td><asp:TextBox ID="txtAp2" runat="server" Text='<%# Bind("SegundoApellido") %>'></asp:TextBox></td>

<td>
<asp:TextBox ID="txtEdadInsert" runat="server"
Text='<%# Bind("Edad") %>'
TextMode="Number"
min="1"
max="100"
required="required"></asp:TextBox>
</td>

<td><asp:TextBox ID="txtDirInsert" runat="server" Text='<%# Bind("Direccion") %>'></asp:TextBox></td>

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
