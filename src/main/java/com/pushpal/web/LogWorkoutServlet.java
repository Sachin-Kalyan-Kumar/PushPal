package com.pushpal.web;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.pushpal.db.DatabaseConnector;

@WebServlet("/LogWorkoutServlet")
public class LogWorkoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String userEmail = (String) request.getSession().getAttribute("email");

        // If the user isn't logged in, stop.
        if (userEmail == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get all the data from the form
        String workoutName = request.getParameter("workout_name");
        String logDate = request.getParameter("log_date");
        String exerciseName = request.getParameter("exercise_name");
        int sets = Integer.parseInt(request.getParameter("sets"));
        int reps = Integer.parseInt(request.getParameter("reps"));
        double weightKg = Double.parseDouble(request.getParameter("weight_kg"));

        Connection conn = DatabaseConnector.getConnection();
        try {
            // The new SQL query that includes workout_name
            String sql = "INSERT INTO workout_logs (user_email, log_date, workout_name, exercise_name, sets, reps, weight_kg) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, userEmail);
            pstmt.setString(2, logDate);
            pstmt.setString(3, workoutName); // Add the new workout name
            pstmt.setString(4, exerciseName);
            pstmt.setInt(5, sets);
            pstmt.setInt(6, reps);
            pstmt.setDouble(7, weightKg);

            pstmt.executeUpdate();

            // Redirect back to the same page, but this time, show the log for the date you just added to.
            response.sendRedirect("log_workout.jsp?view_date=" + logDate);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}