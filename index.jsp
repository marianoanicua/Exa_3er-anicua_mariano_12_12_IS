<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login Administrador - Plataforma IA Generativa</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="height: 100vh;">

<div class="card shadow p-4" style="width: 100%; max-width: 400px;">
    <h4 class="text-center mb-3">Acceso Administrador</h4>
    <p class="text-muted text-center small">Plataforma Universitaria de IA Generativa</p>
    
    <% if (request.getParameter("error") != null) { %>
        <div class="alert alert-danger py-2 text-center">Credenciales incorrectas o sin permisos.</div>
    <% } %>

    <form action="validarLogin.jsp" method="POST">
        <div class="mb-3">
            <label class="form-label">Correo Institucional</label>
            <input type="email" name="correo" class="form-control" placeholder="admin@universidad.edu.mx" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Contraseña</label>
            <input type="password" name="password" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-primary w-100">Iniciar Sesión</button>
    </form>
</div>

</body>
</html>