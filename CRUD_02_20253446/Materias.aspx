<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Materias.aspx.cs" Inherits="CRUD_02_20253446.Materias" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Gestión de Materias</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container mt-5">

            <div class="card shadow">
                <div class="card-header bg-success text-white">
                    <h3 class="mb-0">Gestión de Materias</h3>
                </div>
                <div class="card-body">

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:SportsPlay3 %>"
                        SelectCommand="SELECT * FROM Materia"
                        InsertCommand="INSERT INTO Materia (CodigoMateria, NombreMateria, UV, Prerequisitos) VALUES (@CodigoMateria, @NombreMateria, @UV, @Prerequisitos)"
                        UpdateCommand="UPDATE Materia SET NombreMateria=@NombreMateria, UV=@UV, Prerequisitos=@Prerequisitos WHERE CodigoMateria=@CodigoMateria"
                        DeleteCommand="DELETE FROM Materia WHERE CodigoMateria=@CodigoMateria">

                        <InsertParameters>
                            <asp:Parameter Name="CodigoMateria" Type="String" />
                            <asp:Parameter Name="NombreMateria" Type="String" />
                            <asp:Parameter Name="UV" Type="Int32" />
                            <asp:Parameter Name="Prerequisitos" Type="String" />
                        </InsertParameters>

                        <UpdateParameters>
                            <asp:Parameter Name="CodigoMateria" Type="String" />
                            <asp:Parameter Name="NombreMateria" Type="String" />
                            <asp:Parameter Name="UV" Type="Int32" />
                            <asp:Parameter Name="Prerequisitos" Type="String" />
                        </UpdateParameters>

                        <DeleteParameters>
                            <asp:Parameter Name="CodigoMateria" Type="String" />
                        </DeleteParameters>

                    </asp:SqlDataSource>

                    <asp:ListView ID="ListView1" runat="server"
                        DataSourceID="SqlDataSource1"
                        DataKeyNames="CodigoMateria"
                        InsertItemPosition="LastItem">

                        <LayoutTemplate>
                            <table class="table table-bordered table-striped table-hover">
                                <thead class="table-success">
                                    <tr>
                                        <th>Código</th>
                                        <th>Nombre Materia</th>
                                        <th>UV</th>
                                        <th>Prerequisitos</th>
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
                                <td><%# Eval("CodigoMateria") %></td>
                                <td><%# Eval("NombreMateria") %></td>
                                <td><%# Eval("UV") %></td>
                                <td><%# Eval("Prerequisitos") %></td>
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
                                        Text='<%# Bind("CodigoMateria") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtNombreMateria" runat="server"
                                        Text='<%# Bind("NombreMateria") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtUV" runat="server"
                                        Text='<%# Bind("UV") %>'
                                        CssClass="form-control form-control-sm"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtPrerequisitos" runat="server"
                                        Text='<%# Bind("Prerequisitos") %>'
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
                            <tr class="table-info">
                                <td>
                                    <asp:TextBox ID="txtCodigoInsert" runat="server"
                                        Text='<%# Bind("CodigoMateria") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Código"/>
                                    <asp:RequiredFieldValidator runat="server"
                                        ControlToValidate="txtCodigoInsert"
                                        ErrorMessage="Requerido"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertMateria"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtNombreMateriaInsert" runat="server"
                                        Text='<%# Bind("NombreMateria") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Nombre Materia"/>
                                    <asp:RequiredFieldValidator runat="server"
                                        ControlToValidate="txtNombreMateriaInsert"
                                        ErrorMessage="Requerido"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertMateria"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtUVInsert" runat="server"
                                        Text='<%# Bind("UV") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="UV"/>
                                    <asp:RequiredFieldValidator runat="server"
                                        ControlToValidate="txtUVInsert"
                                        ErrorMessage="Requerido"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertMateria"/>
                                    <asp:RangeValidator runat="server"
                                        ControlToValidate="txtUVInsert"
                                        MinimumValue="1" MaximumValue="10"
                                        Type="Integer"
                                        ErrorMessage="UV inválido (1-10)"
                                        CssClass="text-danger small"
                                        Display="Dynamic"
                                        ValidationGroup="InsertMateria"/>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtPrerequisitosInsert" runat="server"
                                        Text='<%# Bind("Prerequisitos") %>'
                                        CssClass="form-control form-control-sm"
                                        placeholder="Prerequisitos"/>
                                </td>
                                <td>
                                    <asp:Button ID="btnInsertar" runat="server"
                                        CommandName="Insert" Text="Insertar"
                                        CssClass="btn btn-primary btn-sm"
                                        ValidationGroup="InsertMateria"/>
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