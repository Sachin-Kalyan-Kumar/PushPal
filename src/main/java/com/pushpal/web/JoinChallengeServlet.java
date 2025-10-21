package com.pushpal.web;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.pushpal.db.DatabaseConnector;

@WebServlet("/JoinChallengeServlet")
public class JoinChallengeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String userEmail = (String) request.getSession().getAttribute("email");
        int challengeId = Integer.parseInt(request.getParameter("challenge_id"));

        Connection conn = DatabaseConnector.getConnection();
        try {
            // First, check if the user has already joined this challenge
            String checkSql = "SELECT * FROM user_challenges WHERE user_email = ? AND challenge_id = ?";
            PreparedStatement checkPstmt = conn.prepareStatement(checkSql);
            checkPstmt.setString(1, userEmail);
            checkPstmt.setInt(2, challengeId);
            ResultSet rs = checkPstmt.executeQuery();

            if (!rs.next()) {
                // If no record exists, they haven't joined. Let's add them.
                String sql = "INSERT INTO user_challenges (user_email, challenge_id, join_date) VALUES (?, ?, ?)";
                PreparedStatement pstmt = conn.prepareStatement(sql);

                pstmt.setString(1, userEmail);
                pstmt.setInt(2, challengeId);
                pstmt.setDate(3, java.sql.Date.valueOf(LocalDate.now())); // Today's date

                pstmt.executeUpdate();
            }
            // If they have joined, we simply do nothing.

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }

        // Send the user back to the challenges page
        response.sendRedirect("challenges.jsp");
    }
}