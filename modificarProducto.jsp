<%-- 
    Document   : registroProducto
    Created on : 6 nov. 2025, 07:56:57
    Author     : Alumno
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Modificar Producto</title>
    </head>
    <body>
        <%
            Integer cod;
			String nom;
			String mar;
			double preci;
			
			cod = Integer.parseInt(request.getParameter("codigo"));
			nom = request.getParameter("nombre");
			mar = request.getParameter("marca");
			preci = Double.parseDouble(request.getParameter("precio"));
			
			Connection conecta;
			PreparedStatement st;
			Class.forName("com.mysql.cj.jdbc.Driver");
            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/prueba", "root", "n0m3l0");
 			
			String sql = "UPDATE productos SET nombre=?, marca=?, precio= ? WHERE codigo=? ";
            st = conecta.prepareStatement(sql);
            
            st.setString(1, nom);
            st.setString(2, mar);
            st.setDouble(3, preci);
            st.setInt(4, cod);

            // Ejecutar la consulta
            int filasAfectadas = st.executeUpdate();
            
            if (filasAfectadas > 0) {
                out.println("<h3>Producto Modificado exitosamente</h3>");
            } else {
                out.println("<h3>Error al Modificar el producto</h3>");
            }
            
            st.close();
            conecta.close();
			
			System.out.println(preci);
		%>
		<h1> Registro Producto jsp </h1>
    </body>
</html>
