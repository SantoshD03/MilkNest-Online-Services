<%-- 
    Document   : update action.jsp
    Created on : 7 May 2026, 8:12:37 pm
    Author     : Santosh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%-- Import SQL Package --%>
<%@ page import="java.sql.*" %>

<html>
<head>

    <title>Update Profile</title>

</head>

<body>

<h2>Profile Update Status</h2>

<%

// Get Form Values
String id = request.getParameter("id");
String email = request.getParameter("email");
String phone = request.getParameter("phone");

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

    
    // SQL Update Query
    String q = "UPDATE users SET email=?, phone=? WHERE id=?";

    
    // Create PreparedStatement
    PreparedStatement ps = con.prepareStatement(q);

    
    // Set Values
    ps.setString(1, email);
    ps.setString(2, phone);
    ps.setInt(3, Integer.parseInt(id));

    
    // Execute Update
    int x = ps.executeUpdate();

    
    // Check Result
    if(x > 0)
    {
        out.println("<h3>Profile Updated Successfully</h3>");
    }
    else
    {
        out.println("<h3>Profile Update Failed</h3>");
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
