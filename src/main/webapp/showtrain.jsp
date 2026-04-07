<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Trains</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<jsp:include page="Navbar.jsp"></jsp:include>

<div class="container mt-4">
    <h1>All Trains</h1>
    <table class="table table-bordered table-striped">
        <thead class="thead-dark">
            <tr>
                <th>ID</th>
                <th>Train Name</th>
                <th>Train Number</th>
                <th>Seats Available</th>
                <th>Images</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
<%
    String driver = "com.mysql.cj.jdbc.Driver";
    String url = "jdbc:mysql://localhost:3306/train";
    String sqlname = "root";
    String password = "ashu202002";
    String query = "SELECT * FROM admin";

    Class.forName(driver);
    try (Connection connection = DriverManager.getConnection(url, sqlname, password);
         PreparedStatement ps = connection.prepareStatement(query);
         ResultSet rs = ps.executeQuery()) {

        while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("T_NAME") %></td>
        <td><%= rs.getDouble("NUMBER") %></td>
        <td><%= rs.getInt("SEAT") %></td>
        <td>
            <img src="<%= rs.getString("IMG1") %>" width="60" />
            <img src="<%= rs.getString("IMG2") %>" width="60" />
        </td>
        <%
            String role = (String) session.getAttribute("role");
            if ("admin".equals(role)) {
        %>
        <td>
            <a href="deleteById?Id=<%= rs.getInt("id") %>" 
               class="btn btn-danger btn-sm" 
               onclick="return confirm('Are you sure?');">Delete</a>
            <a href="editProduct.jsp?id=<%= rs.getInt("id") %>" 
               class="btn btn-primary btn-sm">Edit</a>
        </td>
        <%
            } else { 
        %>
        <td>-</td>
        <%
            }
        %>
    </tr>
<%
        } // end while
    } catch(Exception e) {
        e.printStackTrace();
    }
%>
        </tbody>
    </table>
</div>
</body>
</html>
