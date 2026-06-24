<%-- 
    Document   : remove_staff_member_outcome
    Created on : 15 Jun 2026, 05:02:38
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.StaffMember"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Remove Staff Member Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Staff Member Removed Successfully!</h1>
        
        <%
            Long staffNumber = (Long)request.getAttribute("staffNumber");
        %>
        
        Staff Member <b>[<%=staffNumber%>]</b> has been removed successfully from the database.
        
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
