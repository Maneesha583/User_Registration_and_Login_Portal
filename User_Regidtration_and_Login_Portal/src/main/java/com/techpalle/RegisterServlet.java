package com.techpalle;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String name = request.getParameter("tbName");
		String email = request.getParameter("tbEmail");
		String password = request.getParameter("tbPass");
		String cpassword = request.getParameter("tbCPass");

		Connection con = null;
		PreparedStatement checkStmt = null;
		PreparedStatement insertStmt = null;
		ResultSet rs = null;

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			con = DriverManager.getConnection(
					"jdbc:mysql://localhost:3306/servlet",
					"root",
					"Mani@123");

			// Password validation
			if (!password.equals(cpassword)) {
				response.getWriter().println("Password and Confirm Password do not match!");
				return;
			}

			// Check username already exists
			checkStmt = con.prepareStatement(
					"SELECT * FROM Users WHERE Username=?");

			checkStmt.setString(1, name);

			rs = checkStmt.executeQuery();

			if (rs.next()) {
				response.getWriter().println("Username already exists!");
			}
			else {

				insertStmt = con.prepareStatement(
						"INSERT INTO Users(Username,Email,Password) VALUES(?,?,?)");

				insertStmt.setString(1, name);
				insertStmt.setString(2, email);
				insertStmt.setString(3, password);

				int rows = insertStmt.executeUpdate();

				if (rows > 0) {

					RequestDispatcher dispatcher =
							request.getRequestDispatcher("login.jsp");

					dispatcher.forward(request, response);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		finally {

			try { if(rs != null) rs.close(); } catch(Exception e) {}
			try { if(checkStmt != null) checkStmt.close(); } catch(Exception e) {}
			try { if(insertStmt != null) insertStmt.close(); } catch(Exception e) {}
			try { if(con != null) con.close(); } catch(Exception e) {}
		}
	}
}