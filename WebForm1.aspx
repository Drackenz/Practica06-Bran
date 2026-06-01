<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Practica6_Bran.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>Crud Empleados</title>
</head>

<body>
<form id="form1" runat="server">

<asp:SqlDataSource ID="SqlDataSource1" runat="server"
ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
SelectCommand="SELECT * FROM Empleados"
InsertCommand="INSERT INTO Empleados (Nombre,Cargo,Sueldo) VALUES (@Nombre,@Cargo,@Sueldo)"
UpdateCommand="UPDATE Empleados SET Nombre=@Nombre,Cargo=@Cargo,Sueldo=@Sueldo WHERE Id=@Id"
DeleteCommand="DELETE FROM Empleados WHERE Id=@Id">

<InsertParameters>
<asp:Parameter Name="Nombre" Type="String" />
<asp:Parameter Name="Cargo" Type="String" />
<asp:Parameter Name="Sueldo" Type="Decimal" />
</InsertParameters>

<UpdateParameters>
<asp:Parameter Name="Nombre" Type="String" />
<asp:Parameter Name="Cargo" Type="String" />
<asp:Parameter Name="Sueldo" Type="Decimal" />
<asp:Parameter Name="Id" Type="Int32" />
</UpdateParameters>

<DeleteParameters>
<asp:Parameter Name="Id" Type="Int32" />
</DeleteParameters>

</asp:SqlDataSource>

<h2>Gestión de Empleados</h2>

<asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1"
DataKeyNames="Id" InsertItemPosition="LastItem">

<LayoutTemplate>
<table border="1">
<tr>
<th>Nombre</th>
<th>Cargo</th>
<th>Sueldo</th>
<th>Acciones</th>
</tr>

<tr runat="server" id="itemPlaceholder"></tr>

</table>
</LayoutTemplate>

<ItemTemplate>
<tr>
<td><%# Eval("Nombre") %></td>
<td><%# Eval("Cargo") %></td>
<td><%# Eval("Sueldo") %></td>
<td>
<asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" />
<asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" />
</td>
</tr>
</ItemTemplate>

<EditItemTemplate>
<tr>
<td><asp:TextBox ID="txtNombre" runat="server" Text='<%# Bind("Nombre") %>'></asp:TextBox></td>
<td><asp:TextBox ID="txtCargo" runat="server" Text='<%# Bind("Cargo") %>'></asp:TextBox></td>
<td><asp:TextBox ID="txtSueldo" runat="server" Text='<%# Bind("Sueldo") %>'></asp:TextBox></td>
<td>
<asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Actualizar" />
<asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" />
</td>
</tr>
</EditItemTemplate>

<InsertItemTemplate>
<tr>
<td><asp:TextBox ID="txtNombreInsert" runat="server" Text='<%# Bind("Nombre") %>'></asp:TextBox></td>
<td><asp:TextBox ID="txtCargoInsert" runat="server" Text='<%# Bind("Cargo") %>'></asp:TextBox></td>
<td><asp:TextBox ID="txtSueldoInsert" runat="server" Text='<%# Bind("Sueldo") %>'></asp:TextBox></td>
<td>
<asp:Button ID="btnInsertar" runat="server" CommandName="Insert" Text="Insertar" />
<asp:Button ID="btnCancelarInsert" runat="server" CommandName="Cancel" Text="Cancelar" />
</td>
</tr>
</InsertItemTemplate>

</asp:ListView>

</form>
</body>
</html>