<%@page import="com.ventaplus.model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>Actualizar Cliente</title>
</head>
<body class="bg-light">
    <% 
        // Recuperamos el cliente que el controlador buscó para editar
        Cliente c = (Cliente) request.getAttribute("clienteSeleccionado"); 
        if(c == null) {
            c = new Cliente(); // Evita errores de pantalla en blanco si se recarga mal
        }
    %>
    <div class="container mt-5" style="max-width: 600px;">
        <div class="card p-4 shadow">
            <h3 class="text-warning mb-3">Modificar Datos del Cliente</h3>
            <hr>
            <form action="ClienteController" method="POST">
                <input type="hidden" name="txtId" value="<%= c.getId() %>">
                
                <div class="mb-3">
                    <label class="form-label fw-bold">ID Cliente (No editable):</label>
                    <input type="text" class="form-control" value="<%= c.getId() %>" disabled>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Nombres:</label>
                    <input type="text" name="txtNombres" value="<%= c.getNombres() != null ? c.getNombres() : "" %>" required class="form-control">
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Apellido Paterno:</label>
                        <input type="text" name="txtApePat" value="<%= c.getApellidoPaterno() != null ? c.getApellidoPaterno() : "" %>" required class="form-control">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Apellido Materno:</label>
                        <input type="text" name="txtApeMat" value="<%= c.getApellidoMaterno() != null ? c.getApellidoMaterno() : "" %>" required class="form-control">
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">DNI:</label>
                        <input type="text" name="txtDni" value="<%= c.getDni() != null ? c.getDni() : "" %>" required class="form-control" maxlength="8">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Teléfono:</label>
                        <input type="text" name="txtTel" value="<%= c.getTelefono() != null ? c.getTelefono() : "" %>" class="form-control">
                    </div>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">Correo Electrónico:</label>
                    <input type="email" name="txtCorreo" value="<%= c.getCorreo() != null ? c.getCorreo() : "" %>" class="form-control">
                </div>
                
                <div class="mb-4">
                    <label class="form-label fw-bold">Estado:</label>
                    <select name="txtEstado" class="form-select">
                        <option value="A" <%= "A".equals(c.getEstado()) ? "selected" : "" %>>Activo</option>
                        <option value="I" <%= "I".equals(c.getEstado()) ? "selected" : "" %>>Inactivo</option>
                    </select>
                </div>
                
                <div class="d-flex justify-content-between">
                    <input type="submit" name="accion" value="ActualizarCliente" class="btn btn-primary fw-bold px-4">
                    <a href="ClienteController?accion=listar" class="btn btn-secondary px-4">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
