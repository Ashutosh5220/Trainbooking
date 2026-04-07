<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Ticket</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<jsp:include page="Navbar.jsp"></jsp:include>

<div class="container mt-5" style="max-width:600px;">
    <div class="card shadow p-4">
        <h3 class="mb-3">🎟️ Ticket Confirmation</h3>
        <p><strong>Booking ID:</strong> <%= request.getAttribute("bookingId") %></p>
        <p><strong>Train Name:</strong> <%= request.getAttribute("trainName") %></p>
        <p><strong>Category:</strong> <%= request.getAttribute("category") %></p>
        <p><strong>Seats Booked:</strong> <%= request.getAttribute("seats") %></p>
        <a href="home.jsp" class="btn btn-primary mt-3">Back to Home</a>
    </div>
</div>
</body>
</html>
