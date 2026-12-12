<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String correo = request.getParameter("correo");
    String password = request.getParameter("password");

    String url = "jdbc:mysql://localhost:3306/bd_plataforma_ia?useSSL=false&serverTimezone=UTC";
    String userDB = "root";
    String passDB = "";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, userDB, passDB);
        
        String sql = "SELECT * FROM usuarios WHERE correo = ? AND password = ? AND rol = 'Administrador'";
        ps = conn.prepareStatement(sql);
        ps.setString(1, correo);
        ps.setString(2, password);
        rs = ps.executeQuery();

        if (rs.next()) {
            session.setAttribute("usuario", rs.getString("correo"));
            session.setAttribute("rol", rs.getString("rol"));
            response.sendRedirect("panel.jsp");
        } else {
            response.sendRedirect("index.jsp?error=1");
        }
    } catch (Exception e) {
        out.println("Error de conexión: " + e.getMessage());
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
%>