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
        <title>Registro del Producto</title>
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
 			
			String sql = "INSERT INTO productos (codigo, nombre, marca, precio) VALUES (?, ?, ?, ?)";
            st = conecta.prepareStatement(sql);
            
            // Establecer los parámetros en el PreparedStatement
            st.setInt(1, cod);
            st.setString(2, nom);
            st.setString(3, mar);
            st.setDouble(4, preci);
            
            // Ejecutar la consulta
            int filasAfectadas = st.executeUpdate();
            
            if (filasAfectadas > 0) {
                out.println("<h3>Producto registrado exitosamente</h3>");
            } else {
                out.println("<h3>Error al registrar el producto</h3>");
            }
            
            st.close();
            conecta.close();
			
			System.out.println(preci);
		%>
		<h1> Registro Producto jsp </h1>
    </body>
</html>
