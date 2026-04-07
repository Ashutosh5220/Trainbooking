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

@WebServlet("/showBooking")
public class showBooking extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public showBooking() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");

        // Only admin can access
        if (role == null || !"admin".equalsIgnoreCase(role)) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Use top-level Booking class
        ArrayList<Booking> bookings = new ArrayList<>();

        String driver = "com.mysql.cj.jdbc.Driver";
        String url = "jdbc:mysql://localhost:3306/train";
        String dbUsername = "root";
        String dbPassword = "ashu202002";

        String query = "SELECT * FROM bookings"; // fetch all bookings

        try {
            Class.forName(driver);
            Connection conn = DriverManager.getConnection(url, dbUsername, dbPassword);

            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(query);

            while (rs.next()) {
                // Use your top-level Booking class constructor
            	bookings.add(new Booking(
            		    rs.getInt("booking_id"),
            		    rs.getString("train_name"),
            		    rs.getInt("seats_booked"),
            		    rs.getTimestamp("booking_date")
            		));
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Set title for JSP heading
        request.setAttribute("title", "All Bookings");

        // Set bookings and forward to JSP
        request.setAttribute("bookings", bookings);
        RequestDispatcher dispatcher = request.getRequestDispatcher("showBooking.jsp");
        dispatcher.forward(request, response);
    }
}
