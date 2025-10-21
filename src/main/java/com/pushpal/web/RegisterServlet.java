package com.pushpal.web;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.pushpal.db.DatabaseConnector;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password"); // Get the password from the form

        Connection conn = DatabaseConnector.getConnection();
        PreparedStatement pstmt = null;

        try {
            // Updated SQL query that includes the password column
            String sql = "INSERT INTO users (username, email, password) VALUES (?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, email);
            pstmt.setString(3, password); // Add the password to the SQL statement

            int rowsAffected = pstmt.executeUpdate();

            if (rowsAffected > 0) {
                // It worked! Redirect to the login page.
                response.sendRedirect("login.jsp?registered=true");
            } else {
                response.getWriter().println("<h1>Registration Failed.</h1>");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("<h1>Error: Could not add data to the database.</h1>");
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
  }
}