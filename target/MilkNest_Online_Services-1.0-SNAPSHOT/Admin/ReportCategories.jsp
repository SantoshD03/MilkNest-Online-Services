<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.milknest.milknest_online_services.DataAccess"%>
<%
    Connection con = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;
    
    try {
        con = DataAccess.getConnection();
        String query = "SELECT category_id, category_name, category_img FROM tb_categorymaster";
        stmt = con.prepareStatement(query);
        rs = stmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Category Report</title>
    <style>
        body { font-family: Arial, sans-serif; }
        h2 { text-align: center; margin-top: 50px; }
        table { width: 80%; border-collapse: collapse; margin: 20px auto; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #007bff; color: white; }
        img { width: 50px; height: 50px; object-fit: cover; }
    </style>
</head>
<body>
    <%@include file="ReportsNavbar.jsp" %>
    <h2>Category Report</h2>
    
    <table>
        <tr>
            <th>Category ID</th>
            <th>Category Name</th>
            <th>Image</th>
        </tr>
        <%
            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("category_id") %></td>
            <td><%= rs.getString("category_name") %></td>
            <td><img src="<%= rs.getString("category_img") %>" alt="Category Image"></td>
        </tr>
        <%
            }
        %>
    </table>
    
    <%
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (con != null) con.close();
        }
    %>
</body>
</html>