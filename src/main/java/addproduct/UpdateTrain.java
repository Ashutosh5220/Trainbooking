package addproduct;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateProduct")
public class UpdateTrain extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("t_name");
        double qty = Double.parseDouble(request.getParameter("number"));
        int  seat= Integer.parseInt(request.getParameter("seat"));
        String img1 = request.getParameter("Img1");
        String img2 = request.getParameter("Img2");
        

        String driver = "com.mysql.cj.jdbc.Driver";
        String url = "jdbc:mysql://localhost:3306/train";
        String sqlname = "root";
        String password = "ashu202002";

        try {
            Class.forName(driver);
            Connection conn = DriverManager.getConnection(url, sqlname, password);

            String query = "UPDATE admin SET T_NAME=?, SEAT=?, NUMBER=?, IMG1=?, IMG2=? WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, name);  
            stmt.setInt(2, seat);     
            stmt.setDouble(3, qty);   
            stmt.setString(4, img1);  
            stmt.setString(5, img2);  
            stmt.setInt(6, id);       


            int rowsUpdated = stmt.executeUpdate();
            System.out.println("Updated rows: " + rowsUpdated);

            conn.close();
            response.sendRedirect("home.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Update failed.");
        }
    }
}
