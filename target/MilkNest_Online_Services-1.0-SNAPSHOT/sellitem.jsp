<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%-- Import SQL Package --%>
<%@ page import="java.sql.*" %>

<html>
<head>

    <title>E-Commerce Stock Management</title>

    <style>
        table{
            border-collapse: collapse;
            width: 50%;
        }

        th, td{
            border: 1px solid black;
            padding: 10px;
            text-align: center;
        }

        th{
            background-color: lightgray;
        }
    </style>

</head>

<body>

<h2>Available Product Stock</h2>

<%
    
Connection con = null;

try
{
    
    // Load JDBC Driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    
    // Database Connection
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/ecommerce",
        "root",
        "root"
    );

    
    // SQL Query to Fetch Products
    String selectQuery = "SELECT * FROM products";

    
    // Create Statement
    Statement st = con.createStatement();

    
    // Execute Query
    ResultSet rs = st.executeQuery(selectQuery);

%>

<!-- Product Stock Table -->
<table>

    <tr>
        <th>Product ID</th>
        <th>Product Name</th>
        <th>Available Quantity</th>
    </tr>

<%
    
    // Display Product Records
    while(rs.next())
    {
%>

    <tr>
        <td><%= rs.getInt("product_id") %></td>
        <td><%= rs.getString("product_name") %></td>
        <td><%= rs.getInt("quantity") %></td>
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

<!-- Sell Item Form -->
<h2>Sell Product</h2>

<form method="post">

    Enter Product ID:
    <input type="text" name="pid" required>

    <input type="submit" value="Sell Item">

</form>

<%

/* 
   Get Product ID from form
*/
String pid = request.getParameter("pid");

/* 
   Check whether form is submitted
*/
if(pid != null)
{
    try
    {

        // SQL Update Query
        String updateQuery =
        "UPDATE products SET quantity = quantity - 1 WHERE product_id = ? AND quantity > 0";

        
        // Create PreparedStatement
        PreparedStatement ps = con.prepareStatement(updateQuery);

        
        // Set Product ID
        ps.setInt(1, Integer.parseInt(pid));

        
        // Execute Update
        int x = ps.executeUpdate();

        
        // Display Result
        if(x > 0)
        {
            out.println("<h3>Item Sold Successfully</h3>");
        }
        else
        {
            out.println("<h3>Product Out of Stock or Invalid Product ID</h3>");
        }

    }
    catch(Exception e)
    {
        out.println(e);
    }
    
    
    // Refresh Page Automatically
    response.sendRedirect("sellitem.jsp");
}
%>

</body>
</html>