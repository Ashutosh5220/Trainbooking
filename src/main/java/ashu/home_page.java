package ashu;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/user")
public class home_page extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public home_page() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<Train> trainList = new ArrayList<>();

        // Database connection
        String driver = "com.mysql.cj.jdbc.Driver";
        String url = "jdbc:mysql://localhost:3306/train"; // your DB name
        String username = "root";
        String password = "ashu202002";
        String query = "SELECT T_NAME, NUMBER, SEAT FROM admin"; // table where train info is stored

        try {
            Class.forName(driver);
            Connection connection = DriverManager.getConnection(url, username, password);
            PreparedStatement statement = connection.prepareStatement(query);
            ResultSet rs = statement.executeQuery();

            while (rs.next()) {
                String name = rs.getString("T_NAME");
                double price = rs.getDouble("NUMBER");
                int qty = rs.getInt("SEAT");
                trainList.add(new Train(name, price, qty));
            }

            connection.close();

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        // Send train list to JSP
        request.setAttribute("trains", trainList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("home.jsp");
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    // Inner class to hold train data
    public static class Train {
        private String name;
        private double price;
        private int seats;

        public Train(String name, double price, int seats) {
            this.name = name;
            this.price = price;
            this.seats = seats;
        }

        public String getName() { return name; }
        public double getPrice() { return price; }
        public int getSeats() { return seats; }
    }
}
