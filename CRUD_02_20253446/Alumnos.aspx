<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Alumnos.aspx.cs" Inherits="CRUD_02_20253446.Alumnos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Gestión de Alumnos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container mt-5">

            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h3 class="mb-0">Gestión de Alumnos</h3>
                </div>
                <div class="card-body">

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:SportsPlay3 %>"
                        SelectCommand="SELECT * FROM Alumno"
                        InsertCommand="INSERT INTO Alumno (CodigoAlumno, PrimerNombre, SegundoNombre, PrimerApellido, SegundoApellido, Edad, Direccion) VALUES (@CodigoAlumno, @PrimerNombre, @SegundoNombre, @PrimerApellido, @SegundoApellido, @Edad, @Direccion)"
                        UpdateCommand="UPDATE Alumno SET PrimerNombre=@PrimerNombre, SegundoNombre=@SegundoNombre, PrimerApellido=@PrimerApellido, SegundoApellido=@SegundoApellido, Edad=@Edad, Direccion=@Direccion WHERE CodigoAlumno=@CodigoAlumno"
                        DeleteCommand="DELETE FROM Alumno WHERE CodigoAlumno=@CodigoAlumno">

                        <InsertParameters>
                            <asp:Parameter Name="CodigoAlumno" Type="String" />
                            <asp:Parameter Name="PrimerNombre" Type="String" />
                            <asp:Parameter Name="SegundoNombre" Type="String" />
                            <asp:Parameter Name="PrimerApellido" Type="String" />
                            <asp:Parameter Name="SegundoApellido" Type="String" />
                            <asp:Parameter Name="Edad" Type="Int32" />
                            <asp:Parameter Name="Direccion" Type="String" />
                        </InsertParameters>

                        <UpdateParameters>
                            <asp:Parameter Name="CodigoAlumno" Type="String" />
                            <asp:Parameter Name="PrimerNombre" Type="String" />
                            <asp:Parameter Name="SegundoNombre" Type="String" />
                            <asp:Parameter Name="PrimerApellido" Type="String" />
                            <asp:Parameter Name="SegundoApellido" Type="String" />
                            <asp:Parameter Name="Edad" Type="Int32" />
                            <asp:Parameter Name="Direccion" Type="String" />
                        </UpdateParameters>

                        <DeleteParameters>
                            <asp:Parameter Name="CodigoAlumno" Type="String" />
                        </DeleteParameters>

                    </asp:SqlDataSource>

                    <asp:ListView ID="ListView1" runat="server"
                        DataSourceID="SqlDataSource1"
                        DataKeyNames="CodigoAlumno"
                        InsertItemPosition="LastItem">

                        <LayoutTemplate>
                            <table class="table table-bordered table-striped table-hover">
                                <thead class="table-primary">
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
                                </thead>
                                <tbody>
                                    <tr runat="server" id="itemPlaceholder"></tr>
                                </tbody>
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
                                    <asp:Button ID="btnEditar" runat="server"
                                        CommandName="Edit" Text="Editar"
                                        CssClass="btn btn-warning btn-sm"/>
                                    <asp:Button ID="btnEliminar" runat="server"
                                        CommandName="Delete" Text="Eliminar"
                                        CssClass="btn btn-danger btn-sm"
                                        OnClientClick="return confirm('¿Seguro que deseas eliminar?');"/>
                                </td>
                            </tr>
                        </ItemTemplate>

                        <EditItemTemplate>
                            <tr class="table-warning">
                                <td>
                                    <asp:TextBox ID="txtCodigo" runat="server"
                                        Text='<%# Bind("CodigoAlumno") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtPrimerNombre" runat="server"
                                        Text='<%# Bind("PrimerNombre") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtSegundoNombre" runat="server"
                                        Text='<%# Bind("SegundoNombre") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtPrimerApellido" runat="server"
                                        Text='<%# Bind("PrimerApellido") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtSegundoApellido" runat="server"
                                        Text='<%# Bind("SegundoApellido") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtEdad" runat="server"
                                        Text='<%# Bind("Edad") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtDireccion" runat="server"
                                        Text='<%# Bind("Direccion") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:Button ID="btnActualizar" runat="server"
                                        CommandName="Update" Text="Actualizar"
                                        CssClass="btn btn-success btn-sm"/>
                                    <asp:Button ID="btnCancelar" runat="server"
                                        CommandName="Cancel" Text="Cancelar"
                                        CssClass="btn btn-secondary btn-sm"/>
                                </td>
                            </tr>
                        </EditItemTemplate>

                        <InsertItemTemplate>
                            <tr class="table-success">
                                <td>
                                    <asp:TextBox ID="txtCodigoInsert" runat="server"
                                        Text='<%# Bind("CodigoAlumno") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Código"/>
                                    <asp:RequiredFieldValidator runat="server"
                                        ControlToValidate="txtCodigoInsert"
                                        ErrorMessage="Requerido"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertAlumno"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtPrimerNombreInsert" runat="server"
                                        Text='<%# Bind("PrimerNombre") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Primer Nombre"/>
                                    <asp:RequiredFieldValidator runat="server"
                                        ControlToValidate="txtPrimerNombreInsert"
                                        ErrorMessage="Requerido"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertAlumno"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtSegundoNombreInsert" runat="server"
                                        Text='<%# Bind("SegundoNombre") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Segundo Nombre"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtPrimerApellidoInsert" runat="server"
                                        Text='<%# Bind("PrimerApellido") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Primer Apellido"/>
                                    <asp:RequiredFieldValidator runat="server"
                                        ControlToValidate="txtPrimerApellidoInsert"
                                        ErrorMessage="Requerido"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertAlumno"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtSegundoApellidoInsert" runat="server"
                                        Text='<%# Bind("SegundoApellido") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Segundo Apellido"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtEdadInsert" runat="server"
                                        Text='<%# Bind("Edad") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Edad"/>
                                    <asp:RequiredFieldValidator runat="server"
                                        ControlToValidate="txtEdadInsert"
                                        ErrorMessage="Requerido"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertAlumno"/>
                                    <asp:RangeValidator runat="server"
                                        ControlToValidate="txtEdadInsert"
                                        MinimumValue="1" MaximumValue="100"
                                        Type="Integer"
                                        ErrorMessage="Edad inválida (1-100)"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertAlumno"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtDireccionInsert" runat="server"
                                        Text='<%# Bind("Direccion") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Dirección"/>
                                </td>
                                <td>
                                    <asp:Button ID="btnInsertar" runat="server"
                                        CommandName="Insert" Text="Insertar"
                                        CssClass="btn btn-primary btn-sm"
                                        ValidationGroup="InsertAlumno"/>
                                </td>
                            </tr>
                        </InsertItemTemplate>

                    </asp:ListView>

                </div>
            </div>

        </div>
    </form>
</body>
</html>