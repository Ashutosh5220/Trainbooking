package databaseconnection;

import java.io.IOException;


import java.sql.DriverManager;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 * Servlet implementation class Registersave
 */
@WebServlet("/Registersave")
public class Registersave extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Registersave() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		System.out.println("register page...");
		
		String username=request.getParameter("username");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
	
		boolean result=registerdata(username,email,password);
		
		if(result)
		{
			RequestDispatcher dispatcher=request.getRequestDispatcher("login.jsp");
			dispatcher.forward(request, response);
		}
		else
		{
			RequestDispatcher  dispatcher=request.getRequestDispatcher("registeration.jsp");
			dispatcher.forward(request, response);
		}
			
		
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}



	private boolean registerdata(String username, String email, String pass) {
		// TODO Auto-generated method stub
		System.out.println("....*************............");
		String driver="com.mysql.cj.jdbc.Driver";
		String url="jdbc:mysql://localhost:3306/train";
		String sqlname="root";
		String password="ashu202002";
		String query="insert into user (username,email,password,role) values(?,?,?,?)"; 
		
		try {
			Class.forName(driver);  
			System.out.println("driver is found");
			
			Connection connection=DriverManager.getConnection(url,sqlname,password);
			PreparedStatement ps=connection.prepareStatement(query);

			ps.setString(1, username);
			ps.setString(2, email);
			ps.setString(3, pass);
			ps.setString(4, "user");
			int result=ps.executeUpdate();
			connection.close();
			if(result==1)
			{
				return true;
			}
			
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return false;
		
	}
}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	
