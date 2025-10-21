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

<div class="card bg-secondary mb-4">
    <div class="card-body">
        <h2 class="card-title mb-4">Upload New Progress Photo</h2>
        <form action="UploadPhotoServlet" method="post" enctype="multipart/form-data">
            <div class="mb-3">
                <label class="form-label">Photo Description</label>
                <input type="text" class="form-control" name="description" placeholder="e.g., Week 1 - Starting Point" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Photo File</label>
                <input type="file" class="form-control" name="photo" accept="image/png, image/jpeg" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">Upload Photo</button>
        </form>
    </div>
</div>

<h2 class="text-white mb-3">Your Progress Gallery</h2>
<div class="row">
    <%
        // This Java code fetches all photos for the logged-in user
        Connection conn = DatabaseConnector.getConnection();
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            String sql = "SELECT * FROM progress_photos WHERE user_email = ? ORDER BY upload_date DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, userEmail);
            rs = pstmt.executeQuery();

            if (!rs.isBeforeFirst()) {
                out.println("<p class='text-white-50'>You haven't uploaded any photos yet. Upload one to start your journey!</p>");
            }

            while (rs.next()) {
                String fileName = rs.getString("file_name");
                String description = rs.getString("description");
                String uploadDate = rs.getDate("upload_date").toString();
    %>
        <div class="col-md-4 mb-3">
            <div class="card bg-dark">
                <img src="uploads/<%= fileName %>" class="card-img-top" alt="<%= description %>">
                <div class="card-body">
                    <h5 class="card-title"><%= description %></h5>
                    <p class="card-text"><small class="text-white-50">Uploaded: <%= uploadDate %></small></p>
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