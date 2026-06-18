<%-- 
    Document   : edit profile.jsp
    Created on : 7 May 2026, 8:12:02 pm
    Author     : Santosh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%-- Import SQL Package --%>
<%@ page import="java.sql.*" %>

<html>
<head>

    <title>Edit Profile</title>

</head>

<body>

<h2>Edit User Profile</h2>

<%

// Get User ID
String id = request.getParameter("id");

try
{
    
    // Load JDBC Driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    
    // Database Connection
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/userdb",
        "root",
        "root"
    );

    
    // SQL Query to Fetch User Data
    String q = "SELECT * FROM users WHERE id=?";

    
    // Create PreparedStatement
    PreparedStatement ps = con.prepareStatement(q);

    
    // Set ID
    ps.setInt(1, Integer.parseInt(id));

    
    // Execute Query
    ResultSet rs = ps.executeQuery();

    
    // Fetch Record
    if(rs.next())
    {
%>

<!-- Edit Form -->
<form action="updateAction.jsp" method="post">

    <!-- Hidden Field for User ID -->
    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

    
    Name:
    <input type="text" name="name"
           value="<%= rs.getString("name") %>" readonly>
    <br><br>

    
    Email:
    <input type="email" name="email"
           value="<%= rs.getString("email") %>">
    <br><br>

    
    Phone:
    <input type="text" name="phone"
           value="<%= rs.getString("phone") %>">
    <br><br>

    
    <input type="submit" value="Update Profile">

</form>

<%
    }

    
    // Close Connection
    con.close();
}
catch(Exception e)
{
    out.println(e);
}
%>

</body>
</html>
