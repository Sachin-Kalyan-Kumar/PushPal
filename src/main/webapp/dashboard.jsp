<%@ page import="java.sql.*, com.pushpal.db.DatabaseConnector" %>
<%@include file="header.jsp" %>

<%
    // --- 1. SECURITY CHECK ---
    String username = (String) session.getAttribute("username");
    String userEmail = (String) session.getAttribute("email");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return; 
    }
    
    // --- 2. PRE-LOAD DATA FOR THE BENTO BOX ---
    String myGoal = "Not Set";
    String latestPhoto = null;
    int challengesCount = 0;
    String gymCrowd = "N/A";

    Connection conn = DatabaseConnector.getConnection();
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        // Get user's goal
        pstmt = conn.prepareStatement("SELECT fitness_goal FROM users WHERE email = ?");
        pstmt.setString(1, userEmail);
        rs = pstmt.executeQuery();
        if (rs.next() && rs.getString("fitness_goal") != null) {
            myGoal = rs.getString("fitness_goal");
        }

        // Get latest progress photo
        pstmt = conn.prepareStatement("SELECT file_name FROM progress_photos WHERE user_email = ? ORDER BY upload_date DESC LIMIT 1");
        pstmt.setString(1, userEmail);
        rs = pstmt.executeQuery();
        if (rs.next()) {
            latestPhoto = "uploads/" + rs.getString("file_name");
        }

        // Get active challenge count
        pstmt = conn.prepareStatement("SELECT COUNT(*) AS count FROM user_challenges WHERE user_email = ?");
        pstmt.setString(1, userEmail);
        rs = pstmt.executeQuery();
        if (rs.next()) {
            challengesCount = rs.getInt("count");
        }
        
        // Get gym status
        pstmt = conn.prepareStatement("SELECT crowd_level FROM gym_status WHERE gym_id = 1");
        rs = pstmt.executeQuery();
        if (rs.next()) {
            gymCrowd = rs.getString("crowd_level");
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    }
%>

<style>
    .bento-grid {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        grid-template-rows: auto;
        gap: 1rem;
    }
    .bento-box {
        padding: 1.5rem;
    }
    .bento-welcome { grid-column: span 4; }
    .bento-plan { grid-column: span 2; grid-row: span 2; }
    .bento-progress { grid-column: span 2; }
    .bento-log { grid-column: span 1; }
    .bento-challenges { grid-column: span 1; }
    .bento-gym { grid-column: span 1; }
    .bento-partner { grid-column: span 1; }
    
    @media (max-width: 992px) {
        .bento-grid {
            grid-template-columns: repeat(2, 1fr);
        }
        .bento-welcome { grid-column: span 2; }
        .bento-plan { grid-column: span 2; }
    }
    @media (max-width: 576px) {
        .bento-grid {
            grid-template-columns: 1fr;
        }
        .bento-grid > div {
            grid-column: span 1 !important;
        }
    }
    
    .bento-box h4 {
        color: #f0f0f0;
        font-weight: 700;
        margin-bottom: 1rem;
    }
    .bento-box .data-value {
        font-size: 2.5rem;
        font-weight: 700;
        color: var(--brand-color);
        line-height: 1;
    }
    .bento-box .data-label {
        color: #aaa;
        font-size: 0.9rem;
        font-weight: 500;
    }
    .bento-progress .img-preview {
        width: 100%;
        height: 150px;
        object-fit: cover;
        border-radius: 0.75rem;
        border: 1px solid rgba(255, 255, 255, 0.1);
    }
</style>

<div class="bento-grid">

    <div class="card bento-box bento-welcome">
        <h1 class="display-5 fw-bold">Welcome, <span style="color: var(--brand-color);"><%= username %>!</span></h1>
        <p class="col-md-8 fs-4 text-white-50">Here's your complete fitness dashboard. Let's get to work.</p>
    </div>

    <div class="card bento-box bento-plan">
        <h4>My Fitness Profile & Goal</h4>
        <p class="text-white-50">Use this to generate a new plan or update your partner preferences.</p>
        <form action="WorkoutPlanServlet" method="post">
            <div class="row">
                <div class="col-6 mb-2"><label class="form-label">Primary Goal</label><select class="form-select" name="goal" required><option value="<%= myGoal %>">Current: <%= myGoal %></option><option>Bodybuilding</option><option>Powerlifting</option><option>General Fitness</option></select></div>
                <div class="col-6 mb-2"><label class="form-label">Experience</label><select class="form-select" name="level" required><option value="">Select...</option><option>Beginner</option><option>Intermediate</option><option>Advanced</option></select></div>
                <div class="col-6 mb-2"><label class="form-label">Weight (kg)</label><input type="number" class="form-control" name="weight" required></div>
                <div class="col-6 mb-2"><label class="form-label">Body Fat %</label><input type="number" class="form-control" name="bodyfat"></div>
            </div>
            <div class="mb-2"><label class="form-label">Notes:</label><textarea class.form-control" name="physique_details" rows="1"></textarea></div>
            <div class="form-check text-white mb-3"><input class="form-check-input" type="checkbox" name="looking_for_partner" value="true" id="partnerCheck"><label class.form-check-label" for="partnerCheck">I'm looking for a partner!</label></div>
            <button type="submit" class="btn btn-primary w-100">Generate My Plan</button>
        </form>
    </div>

    <div class="card bento-box bento-progress">
        <h4>My Progress</h4>
        <% if (latestPhoto != null) { %>
            <img src="<%= latestPhoto %>" alt="Latest Progress" class="img-preview mb-3">
        <% } else { %>
            <div class.img-preview mb-3 d-flex align-items-center justify-content-center bg-dark text-white-50">No photo uploaded</div>
        <% } %>
        <a href="progress.jsp" class="btn btn-outline-primary w-100">View Full Gallery</a>
    </div>

    <div class="card bento-box bento-log text-center">
        <h4>Log Workout</h4>
        <p class="data-value mb-2">NOW</p>
        <p class="data-label mb-3">Log your workout for today.</p>
        <a href="log_workout.jsp" class="btn btn-primary w-100">Log Workout</a>
    </div>

    <div class="card bento-box bento-challenges text-center">
        <h4>Challenges</h4>
        <p class="data-value mb-2"><%= challengesCount %></p>
        <p class="data-label mb-3">Active challenges in progress.</p>
        <a href="challenges.jsp" class="btn btn-outline-primary w-100">View All</a>
    </div>
    
    <div class="card bento-box bento-gym text-center">
        <h4>Gym Status</h4>
        <p class="data-value mb-2"><%= gymCrowd %></p>
        <p class="data-label mb-3">Current crowd level.</p>
        <a href="gym_status.jsp" class="btn btn-outline-primary w-100">Live Feed</a>
    </div>
    
    <div class="card bento-box bento-partner text-center">
        <h4>Partners</h4>
        <p class="data-value mb-2"><%= myGoal %></p>
        <p class="data-label mb-3">Find partners with this goal.</p>
        <a href="partners.jsp" class="btn btn-outline-primary w-100">Find Now</a>
    </div>

</div>

<%
    String plan = (String) session.getAttribute("workoutPlan");
    if (plan != null) {
%>
    <div class="card mt-4 p-4">
        <h2 class="text-white">Your Newly Generated Plan</h2>
        <hr style="border-color: rgba(255,255,255,0.2);">
        <%= plan %>
        <p class="text-white-50"><strong>Timeline:</strong> <%= session.getAttribute("workoutTimeline") %></p>
    </div>
<%
    session.removeAttribute("workoutPlan");
    session.removeAttribute("workoutTimeline");
    }
%>

<%@include file="footer.jsp" %>