package addproduct;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ShowBookingUser")
public class ShowBookingUser extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ShowBookingUser() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // List to store bookings
        ArrayList<Booking> bookings = new ArrayList<>();

        // Database configuration
        String driver = "com.mysql.cj.jdbc.Driver";
        String url = "jdbc:mysql://localhost:3306/train";
        String dbUsername = "root";
        String dbPassword = "ashu202002";

        // Get logged-in user's email
        HttpSession session = request.getSession();
        String userEmail = (String) session.getAttribute("email");

        if (userEmail == null) {
            response.sendRedirect("login.jsp"); // redirect if not logged in
            return;
        }

        String query = "SELECT * FROM bookings WHERE user_email = ?"; // fetch only this user's bookings

        try {
            Class.forName(driver);
            Connection conn = DriverManager.getConnection(url, dbUsername, dbPassword);

            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, userEmail);

            ResultSet rs = stmt.executeQuery();

            // Populate the bookings list using the top-level Booking class
            while (rs.next()) {
            	bookings.add(new Booking(
            		    rs.getInt("booking_id"),
            		    rs.getString("train_name"),
            		    rs.getString("category"),
            		    rs.getInt("seats_booked"),
            		    rs.getTimestamp("booking_date")
            		));
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Set title for JSP heading
        request.setAttribute("title", "My Bookings");

        // Set bookings attribute and forward to JSP
        request.setAttribute("bookings", bookings);
        RequestDispatcher dispatcher = request.getRequestDispatcher("showBooking.jsp");
        dispatcher.forward(request, response);
    }
}
