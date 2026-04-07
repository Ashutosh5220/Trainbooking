<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Trains - Book Now</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<style>
    body { background-color: #eef2f3; }
    .container { margin-top: 50px; }
    h2 { text-align: center; margin-bottom: 30px; }
</style>
</head>
<body>
<jsp:include page="Navbar.jsp"></jsp:include>

<div class="container">
    <h2>Available Trains</h2>

    <%
        // Get user role from session
        String role = (String) session.getAttribute("role");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/train","root","ashu202002");
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM admin");

            while(rs.next()){
                int id = rs.getInt("id");
                String tname = rs.getString("T_NAME");
                int seats = rs.getInt("SEAT");
                String img1 = rs.getString("IMG1");
    %>

    <div class="card mb-3">
        <div class="card-body">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <strong><%= tname %></strong> | Seats Available: <%= seats %>
                </div>
            </div>

            <% if("user".equals(role)) { %>
                <!-- Booking Form -->
                <form action="BookTrain" method="post" class="mt-2">
                    <input type="hidden" name="trainId" value="<%= id %>">
                    <input type="hidden" name="trainName" value="<%= tname %>">

                    <div class="mb-2">
                        <label>Category:</label>
                        <select name="category" class="form-select form-select-sm" required>
                            <option value="AC">AC</option>
                            <option value="Sleeper">Sleeper</option>
                        </select>
                    </div>

                    <div class="mb-2">
                        <label>Seats to Book:</label>
                        <input type="number" name="seats" min="1" max="<%= seats %>" class="form-control form-control-sm" required>
                    </div>

                    <button type="submit" class="btn btn-primary btn-sm">Book Now</button>
                </form>
            <% } else { %>
                <small class="text-muted">Booking available for users only.</small>
            <% } %>
        </div>
    </div>

    <%
            }
            conn.close();
        } catch(Exception e){
            out.println("Error: " + e.getMessage());
        }
    %>
</div>

</body>
</html>
