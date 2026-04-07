<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Navbar</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
<%
    String name = (String) session.getAttribute("username");  
    String role = (String) session.getAttribute("role");
%>

<nav class="navbar navbar-expand-lg bg-body-tertiary">
  <div class="container-fluid">
    <a class="navbar-brand" href="home.jsp">Train Reservation</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" 
            aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">

        <!-- Home link -->
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="home.jsp">Home</a>
        </li>

        <% if ("admin".equalsIgnoreCase(role)) { %>
            <!-- Admin Train Links -->
            <li class="nav-item"><a class="nav-link" href="addtrain.jsp">Add Train</a></li>
            <li class="nav-item"><a class="nav-link" href="showtrain.jsp">Show Trains</a></li>

            <!-- Admin Booking Link -->
            <li class="nav-item">
              <a class="nav-link" href="showBooking">All Bookings</a>
            </li>

        <% } else if ("user".equalsIgnoreCase(role)) { %>
            <!-- User Train Link -->
            <li class="nav-item"><a class="nav-link" href="showtrain.jsp">Show Trains</a></li>

            <!-- User Booking Link -->
            <li class="nav-item">
              <a class="nav-link" href="ShowBookingUser">My Bookings</a>
            </li>

        <% } else { %>
            <!-- Guest -->
            <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
        <% } %>
      </ul>

      <!-- Right Side -->
      <div class="d-flex">
        <% if (name == null) { %>
          <a href="login.jsp" class="btn btn-primary m-2">Login</a>
        <% } else { %>
          <a href="Logout" class="btn btn-danger m-2">Logout</a>
          <span class="navbar-text ms-2">Welcome, <%= name %></span>
        <% } %>
      </div>
    </div>
  </div>
</nav>
</body>
</html>
