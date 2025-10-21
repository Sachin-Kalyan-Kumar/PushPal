<%@ page import="java.sql.*, com.pushpal.db.DatabaseConnector, java.time.LocalDate" %>
<%@include file="header.jsp" %>

<%
    // Security check
    String userEmail = (String) session.getAttribute("email");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // --- This logic handles viewing past dates ---
    String viewDateStr = request.getParameter("view_date");

    // If no date is selected, default to today's date.
    if (viewDateStr == null || viewDateStr.isEmpty()) {
        viewDateStr = LocalDate.now().toString();
    }
%>

<div class="row">
    <div class="col-md-5">
        <div class="card bg-secondary">
            <div class="card-body">
                <h2 class="card-title mb-4">Log an Exercise</h2>
                <form action="LogWorkoutServlet" method="post">

                    <div class="mb-3">
                        <label class="form-label">Workout Name</label>
                        <input type="text" class="form-control" name="workout_name" placeholder="e.g., Push Day, Leg Day" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Date</label>
                        <input type="date" class="form-control" name="log_date" value="<%= viewDateStr %>" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Exercise Name</label>
                        <input type="text" class="form-control" name="exercise_name" placeholder="e.g., Bench Press" required>
                    </div>

                    <div class="row">
                        <div class="col-4 mb-3"><label class="form-label">Sets</label><input type="number" class="form-control" name="sets" placeholder="3"></div>
                        <div class="col-4 mb-3"><label class="form-label">Reps</label><input type="number" class="form-control" name="reps" placeholder="10"></div>
                        <div class="col-4 mb-3"><label class="form-label">Weight (kg)</label><input type="text" class="form-control" name="weight_kg" placeholder="60.5"></div>
                    </div>

                    <button type="submit" class.btn btn-primary w-100">Add Exercise to Log</button>
                </form>
            </div>
        </div>
    </div>

    <div class="col-md-7">

        <h2 class="text-white mb-3">View Workout Log</h2>
        <form action="log_workout.jsp" method="get" class="d-flex mb-3">
            <input type="date" class="form-control me-2" name="view_date" value="<%= viewDateStr %>">
            <button type="submit" class="btn btn-info">View Date</button>
        </form>

        <div class="card bg-dark">
            <div class="card-body">
                <h4 class="card-title">Log for: <%= viewDateStr %></h4>
                <table class="table table-dark table-striped">
                    <thead>
                        <tr>
                            <th>Workout</th>
                            <th>Exercise</th>
                            <th>Sets</th>
                            <th>Reps</th>
                            <th>Weight</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection conn = DatabaseConnector.getConnection();
                            PreparedStatement pstmt = null;
                            ResultSet rs = null;
                            try {
                                // UPDATED SQL: Uses the selected date, not just CURDATE()
                                String sql = "SELECT * FROM workout_logs WHERE user_email = ? AND log_date = ? ORDER BY log_id";
                                pstmt = conn.prepareStatement(sql);
                                pstmt.setString(1, userEmail);
                                pstmt.setString(2, viewDateStr); // Use the selected date

                                rs = pstmt.executeQuery();

                                if (!rs.isBeforeFirst()) {
                                    out.println("<tr><td colspan='5' class='text-center text-white-50'>No workout logged for this date.</td></tr>");
                                }

                                while (rs.next()) {
                        %>
                            <tr>
                                <td><%= rs.getString("workout_name") %></td>
                                <td><%= rs.getString("exercise_name") %></td>
                                <td><%= rs.getInt("sets") %></td>
                                <td><%= rs.getInt("reps") %></td>
                                <td><%= rs.getDouble("weight_kg") %> kg</td>
                            </tr>
                        <%
                                } // End of while loop
                            } catch (Exception e) {
                                e.printStackTrace();
                            } finally {
                                if (rs != null) rs.close();
                                if (pstmt != null) pstmt.close();
                                if (conn != null) conn.close();
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<%@include file="footer.jsp" %>