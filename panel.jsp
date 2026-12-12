<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Protección de ruta: solo Administrador autenticado
    if (session.getAttribute("usuario") == null || !"Administrador".equals(session.getAttribute("rol"))) {
        response.sendRedirect("index.jsp");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/bd_plataforma_ia?useSSL=false&serverTimezone=UTC";
    String userDB = "root";
    String passDB = "";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Contenidos IA - Administrador</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark px-4">
    <span class="navbar-brand">IA Generativa Universitaria | Panel Admin</span>
    <div class="text-white">
        <span class="me-3 small"><%= session.getAttribute("usuario") %></span>
        <a href="logout.jsp" class="btn btn-outline-light btn-sm">Cerrar Sesión</a>
    </div>
</nav>

<div class="container my-4">
    
    <!-- RF-02: Formulario de 3 campos para nuevo contenido -->
    <div class="card shadow-sm mb-5">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0">Registrar Nuevo Tip, Curso o Consejo (RF-02)</h5>
        </div>
        <div class="card-body">
            <% if ("ok".equals(request.getParameter("msg"))) { %>
                <div class="alert alert-success">Contenido guardado correctamente en la base de datos.</div>
            <% } %>
            <form action="guardarContenido.jsp" method="POST" class="row g-3">
                <div class="col-md-4">
                    <label class="form-label">1. Título del Contenido</label>
                    <input type="text" name="titulo" class="form-control" placeholder="Ej. Prompts para resumir PDFs" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">2. URL de la Imagen</label>
                    <input type="url" name="url_imagen" class="form-control" placeholder="https://ejemplo.com/imagen.jpg" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">3. Descripción / Tip / Consejo</label>
                    <textarea name="descripcion" class="form-control" rows="1" placeholder="Escribe el consejo o detalle del curso..." required></textarea>
                </div>
                <div class="col-12 text-end">
                    <button type="submit" class="btn btn-success">Guardar en Base de Datos</button>
                </div>
            </form>
        </div>
    </div>

    <!-- RF-01: Catálogo de cursos/tips con imágenes desde BD -->
    <h4 class="mb-3">Catálogo de Cursos, Tips y Consejos (RF-01)</h4>
    <div class="row row-cols-1 row-cols-md-3 g-4 mb-5">
        <%
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, userDB, passDB);
                stmt = conn.createStatement();
                rs = stmt.executeQuery("SELECT * FROM contenidos ORDER BY id_contenido DESC");

                while (rs.next()) {
        %>
        <div class="col">
            <div class="card h-100 shadow-sm">
                <img src="<%= rs.getString("url_imagen") %>" class="card-img-top" alt="Imagen curso" style="height: 180px; object-fit: cover;">
                <div class="card-body">
                    <h5 class="card-title"><%= rs.getString("titulo") %></h5>
                    <p class="card-text text-muted small"><%= rs.getString("descripcion") %></p>
                </div>
            </div>
        </div>
        <%
                }
        %>
    </div>

    <!-- RF-02: Consulta en formato lista de contenidos -->
    <h4 class="mb-3">Lista de Contenidos Registrados (RF-02)</h4>
    <div class="table-responsive bg-white shadow-sm rounded p-3">
        <table class="table table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Título</th>
                    <th>Descripción</th>
                    <th>Recurso Visual</th>
                </tr>
            </thead>
            <tbody>
                <%
                    rs.beforeFirst(); // Regresa el cursor al inicio para reutilizar la consulta
                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("id_contenido") %></td>
                    <td><strong><%= rs.getString("titulo") %></strong></td>
                    <td><%= rs.getString("descripcion") %></td>
                    <td><a href="<%= rs.getString("url_imagen") %>" target="_blank">Ver imagen</a></td>
                </tr>
                <%
                    }
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                } finally {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                }
                %>
            </tbody>
        </table>
    </div>

</div>
</body>
</html>