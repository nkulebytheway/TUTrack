<%-- 
    Document   : view_all_staff_members_outcome
    Created on : 14 Jun 2026, 2:01:10 PM
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.StaffMember"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View All Staff Members Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Staff Members Found</h1>
        
        <%
            List<StaffMember> members = (List<StaffMember>)request.getAttribute("members");
        %>
        
        <table border="1">
            <%
                for(int i=0; i<members.size(); i++){
                    StaffMember member = members.get(i);
                    Long staffNumber = member.getId();
                    String name = member.getName();
                    String surname = member.getSurname();
                    String email = member.getEmail();
                    String department = member.getDepartment();
                
            %>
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
            <%
                }
            %>
        </table>
        
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
