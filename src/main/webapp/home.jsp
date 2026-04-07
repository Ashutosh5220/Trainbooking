<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home - Train Reservation</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<style>
    /* Background Image */
   body {
    background: url('https://thumbs.dreamstime.com/b/children-sitting-waiting-train-to-go-home-miss-168674031.jpg') 
                no-repeat center center fixed;
    background-size: cover;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}


    /* Dark Overlay */
    body::before {
        content: "";
        position: fixed;
        top: 0; left: 0; right: 0; bottom: 0;
        background: rgba(0,0,0,0.55); 
        z-index: -1;
    }

    /* Container */
    .container {
        margin-top: 50px;
        max-width: 850px;
    }

    /* Heading */
    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #fff;
        font-weight: bold;
        text-shadow: 2px 2px 6px rgba(0,0,0,0.6);
    }

    /* Card Styling */
    .card {
        border-radius: 15px;
        backdrop-filter: blur(10px); /* frosted glass effect */
        background: rgba(255, 255, 255, 0.75);
        box-shadow: 0 6px 18px rgba(0,0,0,0.4);
        transition: transform 0.25s ease, box-shadow 0.25s ease;
    }
    .card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 24px rgba(0,0,0,0.5);
    }

    /* Inside card */
    .card-body {
        padding: 15px 20px;
    }

    /* Buttons */
    .btn-primary {
        border-radius: 20px;
        padding: 6px 18px;
        font-size: 14px;
        font-weight: 500;
        box-shadow: 0 3px 8px rgba(0,0,0,0.3);
        transition: 0.3s;
    }
    .btn-primary:hover {
        background-color: #004aad;
        box-shadow: 0 5px 12px rgba(0,0,0,0.4);
    }
</style>
</head>
<body>
<jsp:include page="Navbar.jsp"></jsp:include>

<div class="container">
    <h2>Available Trains</h2>

    <%
        String role = (String) session.getAttribute("role"); // get role from session

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/train", "root", "ashu202002");
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM admin");

            while(rs.next()) {
                int id = rs.getInt("id");
                String tname = rs.getString("T_NAME");
                int seats = rs.getInt("SEAT");
    %>
                <div class="card mb-3">
                    <div class="card-body d-flex justify-content-between align-items-center">
                        <div>
                            <strong><%= tname %></strong> | Seats Available: <%= seats %>
                        </div>
                        <div>
                            <% if ("user".equals(role)) { %>
                                <form action="BookTrain" method="post">
                                    <input type="hidden" name="trainId" value="<%= id %>">
                                    <input type="hidden" name="trainName" value="<%= tname %>">
                                    <input type="hidden" name="seatsAvailable" value="<%= seats %>">
                                    <button type="submit" class="btn btn-primary btn-sm">Book Now</button>
                                </form>
                            <% } %>
                        </div>
                    </div>
                </div>
    <%
            }
            conn.close();
        } catch(Exception e) {
            out.println("Error: " + e.getMessage());
        }
    %>
</div>
</body>
</html>
