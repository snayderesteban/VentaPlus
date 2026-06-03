<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>Nuevo Cliente</title>
</head>
<body class="bg-light">
    <div class="container mt-5" style="max-width: 600px;">
        <div class="card p-4 shadow">
            <h3 class="text-success mb-3">Registrar Nuevo Cliente</h3>
            <hr>
            <form action="ClienteController" method="POST">
                <div class="mb-3">
                    <label class="form-label fw-bold">Nombres:</label>
                    <input type="text" name="txtNombres" placeholder="Ej. Juan" required class="form-control">
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Apellido Paterno:</label>
                        <input type="text" name="txtApePat" placeholder="Ej. Pérez" required class="form-control">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Apellido Materno:</label>
                        <input type="text" name="txtApeMat" placeholder="Ej. Quispe" required class="form-control">
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">DNI:</label>
                        <input type="text" name="txtDni" placeholder="8 dígitos" required class="form-control" maxlength="8">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Teléfono:</label>
                        <input type="text" name="txtTel" placeholder="Ej. 987654321" class="form-control">
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label fw-bold">Correo Electrónico:</label>
                    <input type="email" name="txtCorreo" placeholder="juan.perez@correo.com" class="form-control">
                </div>
                <div class="mb-4">
                    <label class="form-label fw-bold">Estado:</label>
                    <select name="txtEstado" class="form-select">
                        <option value="A">Activo</option>
                        <option value="I">Inactivo</option>
                    </select>
                </div>
                
                <div class="d-flex justify-content-between">
                    <input type="submit" name="accion" value="GuardarNuevo" class="btn btn-success fw-bold px-4">
                    <a href="ClienteController?accion=listar" class="btn btn-secondary px-4">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>