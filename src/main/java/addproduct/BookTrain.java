package addproduct;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/BookTrain")
public class BookTrain extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        try {
            int trainId = Integer.parseInt(request.getParameter("trainId"));
            String trainName = request.getParameter("trainName");
            String category = request.getParameter("category");
            int seatsRequested = Integer.parseInt(request.getParameter("seats"));
            String userEmail = (String) request.getSession().getAttribute("email"); // optional: track user

            Class.forName("com.mysql.cj.jdbc.Driver");
            try(Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/train","root","ashu202002")) {

                // Check seats
                PreparedStatement ps1 = conn.prepareStatement("SELECT SEAT FROM admin WHERE id=?");
                ps1.setInt(1, trainId);
                ResultSet rs = ps1.executeQuery();

                if(rs.next()){
                    int seatsAvailable = rs.getInt("SEAT");
                    if(seatsRequested <= seatsAvailable){
                        // Insert booking
                        PreparedStatement ps2 = conn.prepareStatement(
                            "INSERT INTO bookings (train_id, train_name, category, seats_booked, user_email) VALUES (?,?,?,?,?)",
                            Statement.RETURN_GENERATED_KEYS
                        );
                        ps2.setInt(1, trainId);
                        ps2.setString(2, trainName);
                        ps2.setString(3, category);
                        ps2.setInt(4, seatsRequested);
                        ps2.setString(5, userEmail);
                        ps2.executeUpdate();

                        ResultSet keys = ps2.getGeneratedKeys();
                        int bookingId = 0;
                        if(keys.next()){
                            bookingId = keys.getInt(1);
                        }

                        // Update seats
                        PreparedStatement ps3 = conn.prepareStatement("UPDATE admin SET SEAT=SEAT-? WHERE id=?");
                        ps3.setInt(1, seatsRequested);
                        ps3.setInt(2, trainId);
                        ps3.executeUpdate();

                        request.setAttribute("bookingId", bookingId);
                        request.setAttribute("trainName", trainName);
                        request.setAttribute("category", category);
                        request.setAttribute("seats", seatsRequested);
                        RequestDispatcher rd = request.getRequestDispatcher("ShowTicket.jsp");
                        rd.forward(request, response);
                        return;
                    } else {
                        response.sendRedirect("AvailableTrains.jsp?error=NoSeats");
                        return;
                    }
                } else {
                    response.sendRedirect("AvailableTrains.jsp?error=TrainNotFound");
                }
            }

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("AvailableTrains.jsp?error=Exception");
        }
    }
}
