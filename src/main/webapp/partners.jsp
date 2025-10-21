<%@ page import="java.sql.*, com.pushpal.db.DatabaseConnector" %>
<%@include file="header.jsp" %>

<%
    // Security check
    String userEmail = (String) session.getAttribute("email");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // --- 1. GET THE CURRENT USER'S GOAL ---
    String myGoal = null;
    Connection conn = DatabaseConnector.getConnection();
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        // First, find out what our own goal is
        String sql = "SELECT fitness_goal FROM users WHERE email = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, userEmail);
        rs = pstmt.executeQuery();
        if (rs.next()) {
            myGoal = rs.getString("fitness_goal");
        }

    } catch (Exception e) {
        e.printStackTrace();
    } 
    // We leave the connection open for the next query (pstmt and rs will be closed and reused)
%>

<div class="card bg-secondary">
    <div class="card-body">
        <h2 class="card-title mb-4">Find a Workout Partner</h2>

        <% if (myGoal == null || myGoal.isEmpty()) { %>
            <div class="alert alert-info">
                Please go to your <a href="dashboard.jsp" class="alert-link">Dashboard</a>, generate a workout plan, and check the "Looking for a partner" box to see matches.
            </div>
        <% } else { %>
            <h4 class="text-white">Showing matches for your goal: <span class="text-primary"><%= myGoal %></span></h4>
            <p class.text-white-50">Here are other users who are also looking for a partner with the same goal.</p>

            <div class="row">
                <%
                    // --- 2. FIND ALL MATCHES ---
                    try {
                        String sql = "SELECT * FROM users WHERE fitness_goal = ? AND looking_for_partner = TRUE AND email != ?";
                        pstmt = conn.prepareStatement(sql);
                        pstmt.setString(1, myGoal);
                        pstmt.setString(2, userEmail); // Make sure we don't match with ourselves
                        rs = pstmt.executeQuery();

                        if (!rs.isBeforeFirst()) {
                            out.println("<p class='text-white-50'>No partners found for this goal yet. Check back soon!</p>");
                        }

                        while (rs.next()) {
                %>
                            <div class="col-md-6 mb-3">
                                <div class="card bg-dark">
                                    <div class="card-body">
                                        <h5 class.card-title"><%= rs.getString("username") %></h5>
                                        <p class="card-text">
                                            <strong>Goal:</strong> <%= rs.getString("fitness_goal") %><br>
                                            <strong>Contact:</strong> <%= rs.getString("email") %>
                                        </p>
                                        <a href="mailto:<%= rs.getString("email") %>" class="btn btn-primary">Send Email</a>
                                    </div>
                                </div>
                            </div>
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
            </div> <% } // End of else block %>
    </div>
</div>

<%@include file="footer.jsp" %>