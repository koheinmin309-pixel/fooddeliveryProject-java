package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Customer;

/**
 * Servlet implementation class LoginController
 */
public class LoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		PrintWriter out=response.getWriter();
		HttpSession session=request.getSession();
		
		String name = request.getParameter("name");
		String pass = request.getParameter("password");
		Customer cu=new Customer();
		
		cu.setName(name);
		session.setAttribute("lname", cu);
		boolean result = false;
		String url = "jdbc:mysql://localhost:3306/delivery";
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e3) {
			// TODO Auto-generated catch block
			e3.printStackTrace();
		}

		Connection con = null;
		try {
			con = DriverManager.getConnection(url, "root", "1234");
		} catch (SQLException e2) {
			// TODO Auto-generated catch block
			e2.printStackTrace();
		}
		System.out.println("Connectin is successful!!");

		String query = "select * from customer where cname=? and cpassword=?";
		PreparedStatement sta = null;
		try {
			sta = con.prepareStatement(query);
		} catch (SQLException e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		}
		try {
			sta.setString(1, name);
		} catch (SQLException e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		}
		try {
			sta.setString(2, pass);
		} catch (SQLException e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		}

		ResultSet resultSet = null;
		try {
			resultSet = sta.executeQuery();
		} catch (SQLException e) {
		
			e.printStackTrace();
		}
		try {
			while (resultSet.next()) {
				result = true;
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		
		
		RequestDispatcher rd1=request.getRequestDispatcher("/login.html");
		RequestDispatcher rd2=request.getRequestDispatcher("/index.html");
		if (result == true) {
			
			rd2.forward(request, response);}
		
		else {
			
			rd1.include(request, response);
		out.println("<center>User name and password do not match!!!!</center>");
		}
		
	}

}
