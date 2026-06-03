<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>Menú Principal</title>
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card p-4 shadow">
            <h2>Bienvenido al Sistema VentaPlus</h2>
            <p class="text-muted">Has iniciado sesión correctamente.</p>
            <hr>
            <div class="row mt-4">
                <div class="col-md-4">
                    <div class="card h-100 border-primary">
                        <div class="card-body d-flex flex-column justify-content-between">
                            <h5 class="card-title text-primary">Módulo Clientes</h5>
                            <p class="card-text">Desde aquí puedes buscar, registrar, editar o dar de baja a tus clientes en el sistema.</p>
                            <a href="HomeController?opcion=gestionClientes" class="btn btn-primary w-100 fw-bold">Ir a Gestión de Clientes</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>