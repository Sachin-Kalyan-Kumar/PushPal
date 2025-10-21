<%
    // This command destroys the user's session
    session.invalidate();
    // This command sends the user back to the login page
    response.sendRedirect("login.jsp");
%>