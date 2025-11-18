
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>  <!-- Importa ResultSet -->

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lista de Productos</title>
    </head>
    <body>
        <table border="2">
            <tr>
                <th>Codigo</th><th>Nombre</th><th>Marca</th><th>Precio</th>
            </tr>
        <%
			Connection conecta;
			PreparedStatement st;

			Class.forName("com.mysql.cj.jdbc.Driver");
            conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/prueba", "root", "n0m3l0");

            st = conecta.prepareStatement("SELECT * FROM productos");
            ResultSet rs = st.executeQuery();

           
            
            
		%>

           

        <%
        while(rs.next()){
        %>

        <tr>
            <td><%=rs.getString("codigo")%></td>
            <td><%=rs.getString("nombre")%></td>
            <td><%=rs.getString("marca")%></td>
            <td><%=rs.getString("codigo")%></td>
        </tr>

        <%    
            }
        %>
    </table>
    </body>
</html>
