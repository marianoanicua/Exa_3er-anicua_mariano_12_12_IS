<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");

    if (session.getAttribute("usuario") == null || !"Administrador".equals(session.getAttribute("rol"))) {
        response.sendRedirect("index.jsp");
        return;
    }

    String titulo = request.getParameter("titulo");
    String urlImagen = request.getParameter("url_imagen");
    String descripcion = request.getParameter("descripcion");

    String url = "jdbc:mysql://localhost:3306/bd_plataforma_ia?useSSL=false&serverTimezone=UTC";
    String userDB = "root";
    String passDB = "";

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, userDB, passDB);
        
        String sql = "INSERT INTO contenidos (titulo, descripcion, url_imagen) VALUES (?, ?, ?)";
        ps = conn.prepareStatement(sql);
        ps.setString(1, titulo);
        ps.setString(2, descripcion);
        ps.setString(3, urlImagen);
        ps.executeUpdate();

        response.sendRedirect("panel.jsp?msg=ok");
    } catch (Exception e) {
        out.println("Error al guardar: " + e.getMessage());
    } finally {
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
%>