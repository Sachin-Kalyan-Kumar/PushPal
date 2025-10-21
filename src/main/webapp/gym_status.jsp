<%@ page import="java.sql.Connection, java.sql.Statement, java.sql.ResultSet" %>
<%@ page import="com.pushpal.db.DatabaseConnector" %>
<%@include file="header.jsp" %>

<meta http-equiv="refresh" content="30">

<%
    String gymName = "N/A";
    String crowdLevel = "N/A";
    int machinesAvailable = 0;

    Connection conn = DatabaseConnector.getConnection();
    try {
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM gym_status WHERE gym_id = 1");
        if (rs.next()) {
            gymName = rs.getString("gym_name");
            crowdLevel = rs.getString("crowd_level");
            machinesAvailable = rs.getInt("machines_available");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (conn != null) conn.close();
    }
    
    // Simple logic to change the color of the badge
    String badgeColor = "bg-success"; // Green
    if ("Medium".equals(crowdLevel)) {
        badgeColor = "bg-warning text-dark"; // Yellow
    } else if ("High".equals(crowdLevel)) {
        badgeColor = "bg-danger"; // Red
    }
%>

<div class.card bg-secondary text-white">
    <div class="card-header"><h2 class="card-title">Live Gym Status</h2></div>
    <div class="card-body">
        <h3><%= gymName %></h3>
        <p class="fs-4">Current Crowd Level: <span class="badge <%= badgeColor %> fs-4"><%= crowdLevel %></span></p>
        <p class.fs-4">Estimated Machines Available: <span class="badge bg-info fs-4"><%= machinesAvailable %></span></p>
        <p class="text-white-50">
            <small>This page will automatically refresh every 30 seconds to show the latest data.</small>
        </p>
    </div>
</div>

<%@include file="footer.jsp" %>