<%-- 
    Document   : SearchStaffMemberServlet
    Created on : 15 Jun 2026, 05:25:27
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.StaffMember"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Staff Member Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Staff Member Found</h1>
        
        <%
            StaffMember member = (StaffMember)request.getAttribute("member");
            Long staffNumber = member.getId();
            String name = member.getName();
            String surname = member.getSurname();
            String email = member.getEmail();
            String department = member.getDepartment();
        %>
        
        <table border="1">
            <tr>
                <td>Staff Number: </td>
                <td><%=staffNumber%></td>
            </tr>
            <tr>
                <td>Name: </td>
                <td><%=name%></td>
            </tr>
            <tr>
                <td>Surname: </td>
                <td><%=surname%></td>
            </tr>
            <tr>
                <td>Email: </td>
                <td><%=email%></td>
            </tr>
            <tr>
                <td>Department: </td>
                <td><%=department%></td>
            </tr>
        </table>
            
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
