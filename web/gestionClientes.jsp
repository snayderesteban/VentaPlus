<%@page import="com.ventaplus.model.Cliente"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>Gestión de Clientes</title>
</head>
<body class="bg-light">
    <div class="container mt-4">
        <div class="card p-4 shadow">
            <h2 class="text-primary">Módulo: Gestión de Clientes</h2>
            <hr>
            
            <form action="ClienteController" method="POST" class="row g-3 mb-4">
                <div class="col-auto">
                    <input type="text" name="txtDniBuscar" class="form-control" placeholder="Buscar por DNI...">
                </div>
                <div class="col-auto">
                    <input type="submit" name="accion" value="Buscar" class="btn btn-secondary">
                </div>
                <div class="col-auto">
                    <a href="ClienteController?accion=listar" class="btn btn-outline-dark">Limpiar</a>
                </div>
            </form>

            <table class="table table-striped table-bordered text-center align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>Id</th>
                        <th>DNI</th>
                        <th>Nombres</th>
                        <th>Apellidos</th>
                        <th>Teléfono</th>
                        <th>Correo</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Cliente> lista = (List<Cliente>) request.getAttribute("listaClientes");
                        if (lista != null && !lista.isEmpty()) {
                            for (Cliente c : lista) {
                    %>
                    <tr>
                        <td><%= c.getId() %></td>
                        <td><%= c.getDni() %></td>
                        <td><%= c.getNombres() %></td>
                        <td><%= c.getApellidoPaterno() + " " + c.getApellidoMaterno() %></td>
                        <td><%= c.getTelefono() != null ? c.getTelefono() : "-" %></td>
                        <td><%= c.getCorreo() != null ? c.getCorreo() : "-" %></td>
                        <td>
                            <a href="ClienteController?accion=cargar&id=<%= c.getId() %>" class="btn btn-warning btn-sm fw-bold">Editar</a>
                            <a href="ClienteController?accion=eliminar&id=<%= c.getId() %>" class="btn btn-danger btn-sm fw-bold" onclick="return confirm('¿Seguro que deseas eliminar este cliente?')">Eliminar</a>
                        </td>
                    </tr>
                    <% 
                            } 
                        } else { 
                    %>
                    <tr>
                        <td colspan="7" class="text-muted">No se encontraron clientes activos.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <div class="mt-3">
                <a href="nuevoCliente.jsp" class="btn btn-success fw-bold">Nuevo Cliente</a>
                <a href="principal.jsp" class="btn btn-dark float-end">Volver al Menú</a>
            </div>
        </div>
    </div>
</body>
</html>