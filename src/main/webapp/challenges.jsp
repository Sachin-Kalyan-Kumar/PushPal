<%@ page import="java.sql.*, com.pushpal.db.DatabaseConnector, java.util.ArrayList" %>
<%@include file="header.jsp" %>

<%
    // Security check
    String userEmail = (String) session.getAttribute("email");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h2 class.text-white mb-3">My Current Challenges</h2>
<div class="row">
    <%
        Connection conn = DatabaseConnector.getConnection();
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        // This list will hold the IDs of challenges we've already joined
        ArrayList<Integer> joinedChallengeIds = new ArrayList<>();

        try {
            // This query JOINS the two tables to get the names of challenges *this user* has joined
            String sql = "SELECT c.name, c.description FROM challenges c " +
                         "JOIN user_challenges uc ON c.challenge_id = uc.challenge_id " +
                         "WHERE uc.user_email = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, userEmail);
            rs = pstmt.executeQuery();

            if (!rs.isBeforeFirst()) {
                out.println("<p class='text-white-50'>You haven't joined any challenges yet. See the list below to get started!</p>");
            }

            while (rs.next()) {
    %>
        <div class="col-md-6 mb-3">
            <div class="card bg-dark">
                <div class="card-body">
                    <h5 class="card-title text-primary"><%= rs.getString("name") %></h5>
                    <p class="card-text"><%= rs.getString("description") %></p>
                    <span class="badge bg-success">Status: In Progress</span>
                </div>
            </div>
        </div>
    <%
            } // End of while loop
        } catch (Exception e) {
            e.printStackTrace();
        } 
        // We leave the connection open for the next query
    %>
</div>

<hr class="my-4">

<h2 class.text-white mb-3">Available Community Challenges</h2>
<div class="row">
    <%
        try {
            // This query finds all challenges that this user has NOT joined
            String sql = "SELECT * FROM challenges WHERE challenge_id NOT IN " +
                         "(SELECT challenge_id FROM user_challenges WHERE user_email = ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, userEmail);
            rs = pstmt.executeQuery();

            if (!rs.isBeforeFirst()) {
                out.println("<p class='text-white-50'>You've joined all available challenges!</p>");
            }

            while (rs.next()) {
    %>
        <div class.col-md-6 mb-3">
            <div class="card bg-secondary">
                <div class.card-body">
                    <h5 class="card-title"><%= rs.getString("name") %></h5>
                    <p class="card-text"><%= rs.getString("description") %></p>

                    <form action="JoinChallengeServlet" method="post">
                        <input type="hidden" name="challenge_id" value="<%= rs.getInt("challenge_id") %>">
                        <button type="submit" class="btn btn-primary">Join Challenge</button>
                    </form>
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
</div>

<%@include file="footer.jsp" %>