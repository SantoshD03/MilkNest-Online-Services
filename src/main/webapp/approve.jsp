<%-- 
    Document   : approve.jsp
    Created on : 7 May 2026, 8:04:44 pm
    Author     : Santosh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%-- Import SQL Package --%>
<%@ page import="java.sql.*" %>

<html>
<head>

    <title>Approve Comments</title>

</head>

<body>

<h2>Pending Comments Approval System</h2>

<%
    
Connection con = null;

try
{
    
    // Load JDBC Driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    
    // Database Connection
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/commentsdb",
        "root",
        "root"
    );

    
    // Display All Comments Before Update
    String selectQuery = "SELECT * FROM comments";

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery(selectQuery);

%>

<!-- Comments Table -->
<table border="1" cellpadding="10">

    <tr>
        <th>Comment ID</th>
        <th>Username</th>
        <th>Comment</th>
        <th>Status</th>
    </tr>

<%
    
    // Fetch Records
    while(rs.next())
    {
%>

    <tr>
        <td><%= rs.getInt("comment_id") %></td>
        <td><%= rs.getString("username") %></td>
        <td><%= rs.getString("comment_text") %></td>
        <td><%= rs.getString("status") %></td>
    </tr>

<%
    }
%>

</table>

<%
}
catch(Exception e)
{
    out.println(e);
}
%>

<br><br>

<!-- Approve Button -->
<form method="post">

    <input type="submit" name="approve" value="Approve All Pending Comments">

</form>

<%

/* 
   Check whether button clicked
*/
String approve = request.getParameter("approve");

if(approve != null)
{
    try
    {

        // SQL Update Query
        String updateQuery =
        "UPDATE comments SET status='approved' WHERE status='pending'";

        
        // Create Statement
        Statement st2 = con.createStatement();

        
        // Execute Update Query
        int x = st2.executeUpdate(updateQuery);

        
        // Display Result
        out.println("<h3>" + x + " Pending Comments Approved Successfully</h3>");

    }
    catch(Exception e)
    {
        out.println(e);
    }

    
    // Refresh Page
    response.sendRedirect("approve.jsp");
}
%>

</body>
</html>
