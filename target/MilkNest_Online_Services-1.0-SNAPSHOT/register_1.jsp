<%-- 
    Document   : register.jsp
    Created on : 7 May 2026, 7:30:46 pm
    Author     : Santosh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Conference Registration</title>
</head>
<body>

<h2>National Conference Registration</h2>

<form method="post">
    Name:
    <input type="text" name="name"><br><br>

    Email:
    <input type="email" name="email"><br><br>

    Mobile:
    <input type="text" name="mobile"><br><br>

    College:
    <input type="text" name="college"><br><br>

    <input type="submit" value="Register">
</form>

<%
String name = request.getParameter("name");

if(name != null)
{
    String email = request.getParameter("email");
    String mobile = request.getParameter("mobile");
    String college = request.getParameter("college");

    try
    {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/conference",
            "root",
            "root"
        );

        String q = "INSERT INTO registration(name,email,mobile,college) VALUES(?,?,?,?)";

        PreparedStatement ps = con.prepareStatement(q);

        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, mobile);
        ps.setString(4, college);

        int x = ps.executeUpdate();

        if(x > 0)
        {
            out.println("Registration Successful");
        }

        con.close();
    }
    catch(Exception e)
    {
        out.println(e);
    }
}
%>

</body>
</html>
