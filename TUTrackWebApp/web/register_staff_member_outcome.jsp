<%-- 
    Document   : register_staff_member_outcome
    Created on : 14 Jun 2026, 1:14:44 PM
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Staff Member Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Staff Member Registered Successfully</h1>
        <%
            Long staffNumber = (Long)request.getAttribute("staffNumber");
            String name = (String)request.getAttribute("name");
            String surname = (String)request.getAttribute("surname");
            String email = (String)request.getAttribute("email");
            String department = (String)request.getAttribute("department");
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
