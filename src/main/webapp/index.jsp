<%@ page import="java.sql.Connection" %>
<%@ page import="com.pushpal.db.DatabaseConnector" %>
<html>
<head>
    <title>Database Connection Test</title>
    <style>
        body { font-family: sans-serif; text-align: center; margin-top: 50px; }
        h1 { color: #333; }
        .success { color: green; font-size: 24px; font-weight: bold; border: 2px solid green; padding: 20px; }
        .failure { color: red; font-size: 24px; font-weight: bold; border: 2px solid red; padding: 20px; }
    </style>
</head>
<body>
    <h1>PUSHPAL App: Database Connection Status</h1>
    <hr>
    <%-- This little piece of code runs our Java recipe --%>
    <%
        Connection myConnection = DatabaseConnector.getConnection();

        if (myConnection != null) {
            out.println("<p class='success'>SUCCESS! Connected to the database successfully!</p>");
            myConnection.close();
        } else {
            out.println("<p class='failure'>FAILURE! Could not connect to the database.</p>");
        }
    %>
</body>
</html>