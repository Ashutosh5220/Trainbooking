<%@ page import="java.util.*, addproduct.Booking" %>
<%
    ArrayList<Booking> bookings = (ArrayList<Booking>) request.getAttribute("bookings");
    String role = (String) session.getAttribute("role");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bookings</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* Page background image */
        body {
            background-image: url('https://media.istockphoto.com/id/1334776031/vector/train-station-crowd-flat-design.jpg?s=612x612&w=0&k=20&c=c8d29T271G8n2gQZoESvceOi6fpnoWAohGxYeqIcOHA='); /* Replace with your image path */
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed;
            font-family: Arial, sans-serif;
        }

        /* Table container with some transparency */
        .table-container {
            background-color: rgba(255, 255, 255, 0.9);
            padding: 20px;
            margin: 50px auto;
            border-radius: 15px;
            max-width: 900px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.3);
        }

        /* Table header styling */
        .table thead th {
            background-color: #007bff;
            color: white;
            text-align: center;
        }

        /* Table body styling */
        .table tbody td {
            text-align: center;
        }

        /* Hover effect on rows */
        .table tbody tr:hover {
            background-color: rgba(0, 123, 255, 0.2);
        }
    </style>
</head>
<body>
<jsp:include page="Navbar.jsp"></jsp:include>
<div class="table-container">
    <table class="table table-bordered table-striped mt-3">
       
    <tr>
        <th>Booking ID</th>
        <th>Train Name</th>
        <% if (role != null && !"admin".equalsIgnoreCase(role)) { %>
            <th>Category</th>
        <% } %>
        <th>Seats Booked</th>
        <th>Booking Date</th>
    </tr>
</thead>
<tbody>
<%
    if (bookings != null && !bookings.isEmpty()) {
        for (Booking b : bookings) {
%>
<tr>
    <td><%= b.getBookingId() %></td>
    <td><%= b.getTrainName() %></td>
    <% if (role != null && !"admin".equalsIgnoreCase(role)) { %>
        <td><%= b.getCategory() %></td>
    <% } %>
    <td><%= b.getSeatsBooked() %></td>
    <td><%= b.getBookingDate() %></td>
</tr>
<%
        }
    } else {
%>
<tr>
    <td colspan="5">No bookings found.</td>
</tr>
<%
    }
%>
</tbody>

    </table>
</div>

</body>
</html>
