<%-- 
    Document   : view_all_staff_members
    Created on : 14 Jun 2026, 1:55:37 PM
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View All Staff Members Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>View All Staff Members</h1>
        
        <form action="ViewAllStaffMembersServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="VIEW ALL STAFF MEMBERS" /></td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
