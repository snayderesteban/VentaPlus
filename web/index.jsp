<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>Inicio de Sesión</title>
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="height: 100vh;">
    <div class="card p-4 shadow" style="width: 400px;">
        <h4 class="text-center mb-4">Sistema VentaPlus</h4>
        <% if(request.getAttribute("errorLogin") != null) { %>
            <div class="alert alert-danger p-2 text-center"><%= request.getAttribute("errorLogin") %></div>
        <% } %>
        <form action="HomeController" method="POST">
            <div class="mb-3">
                <label class="form-label">Correo:</label>
                <input type="email" name="txtCorreo" required class="form-control" placeholder="usuario@correo.com">
            </div>
            <div class="mb-3">
                <label class="form-label">Contraseña:</label>
                <input type="password" name="txtContra" required class="form-control" placeholder="******">
            </div>
            <input type="submit" name="accion" value="Ingresar" class="btn btn-primary w-100">
        </form>
    </div>
</body>
</html>