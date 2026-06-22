package com.techpalle;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			System.out.println("=== dopost called ===");
			String email = request.getParameter("tbEmail");
			String password = request.getParameter("tbPass");
			Connection con =null;
			
			ResultSet rs =null;
			
			PreparedStatement st1 = null;
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				con = DriverManager.getConnection("jdbc:mysql://localhost:3306/servlet", "root", "Mani@123");
				st1 = con.prepareStatement("select * from Users where Email=? and Password=?");
				st1.setString(1, email);
				st1.setString(2, password);
				rs =st1.executeQuery();
				if(rs.next()) {

				    // Create Session
				    HttpSession session = request.getSession();

				    // Store username in session
				    session.setAttribute("username", rs.getString("Username"));
				    session.setAttribute("email", rs.getString("Email"));

				    // Forward to home page
				    RequestDispatcher dispatcher = request.getRequestDispatcher("home.jsp");
				    dispatcher.forward(request, response);

				}
				else {
				    RequestDispatcher dispatcher = request.getRequestDispatcher("error.jsp");
				    dispatcher.forward(request, response);
				}
					System.out.println("table is created successfully!,check in Db");
				
				} catch (ClassNotFoundException e) {
				
				// TODO Auto-generated catch block
				e.printStackTrace();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			finally { 
				try { if(rs != null) rs.close(); } catch (Exception e){}
				try { if(st1 != null) st1.close(); } catch (Exception e){}
				try { if(con != null) con.close(); } catch (Exception e){}
			}
}
}
