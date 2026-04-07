package login;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")

public class Login extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Always forward to JSP (not redirect)
        RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        String result = loginUser(email, pass, session);

        if (result.equals("admin") || result.equals("user")) {
            response.sendRedirect("home.jsp");   
        } else {
            request.setAttribute("status", "not");
            RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp"); // ✅ forward to JSP
            dispatcher.forward(request, response);
        }
    }

    public String loginUser(String email, String pass, HttpSession session) {
        String driver = "com.mysql.cj.jdbc.Driver";
        String url = "jdbc:mysql://localhost:3306/train";
        String username = "root";
        String password = "ashu202002";

        String query = "SELECT username, email, password, role FROM user WHERE email=? AND password=?";

        try {
            Class.forName(driver);
            try (Connection connection = DriverManager.getConnection(url, username, password);
                 PreparedStatement statement = connection.prepareStatement(query)) {

                statement.setString(1, email);
                statement.setString(2, pass);

                try (ResultSet result = statement.executeQuery()) {
                    if (result.next()) {
                        session.setAttribute("username", result.getString("username"));
                        session.setAttribute("role", result.getString("role"));
                        session.setAttribute("email", result.getString("email"));  // important for user servlet


                        return result.getString("role"); // either "admin" or "user"
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "not";
    }
}
