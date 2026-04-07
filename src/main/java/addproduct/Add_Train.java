package addproduct;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Add_Train")
public class Add_Train extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Add_Train() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Add Product...");

        // Get form values from request
        String T_name = request.getParameter("t_name");
        double  Quantity= Double.parseDouble(request.getParameter("number"));
        int Seat = Integer.parseInt(request.getParameter("seat"));
        String img1 = request.getParameter("Img1");
        String img2 = request.getParameter("Img2");
        

        // Debug prints
        System.out.println("Received:");
        System.out.println("Name: " + T_name);
        System.out.println("Price: " + Seat);
        System.out.println("Quantity: " + Quantity);
        System.out.println("Image1: " + img1);

        // DB credentials
        String driver = "com.mysql.cj.jdbc.Driver";
        String url = "jdbc:mysql://localhost:3306/train";
        String username = "root";
        String password = "ashu202002";

        // SQL insert query
        String query = "INSERT INTO admin (T_NAME, NUMBER, SEAT, IMG1, IMG2) VALUES (?, ?, ?, ?, ?)";

        try {
            // Load JDBC driver
            Class.forName(driver);

            // Connect to database
            Connection connection = DriverManager.getConnection(url, username, password);
            PreparedStatement statement = connection.prepareStatement(query);

            // Set parameters
            statement.setString(1, T_name);
            statement.setDouble(2, Quantity);
            statement.setInt(3, Seat);
            statement.setString(4, img1);
            statement.setString(5, img2);
          
            // Execute insertion
            int result = statement.executeUpdate();
            System.out.println("Inserted rows: " + result);

            // Pass product info to JSP
            request.setAttribute("name", T_name);
            request.setAttribute("price", Seat);
            request.setAttribute("qty", Quantity);
            request.setAttribute("img1", img1);
            request.setAttribute("img2", img2);
            // Forward to product display page
            RequestDispatcher dispatcher = request.getRequestDispatcher("showtrain.jsp");
            dispatcher.forward(request, response);

            // Close DB connection
            connection.close();

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error occurred.");
        }
    }
}
