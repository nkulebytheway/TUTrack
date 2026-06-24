<%-- 
    Document   : search_staff_member
    Created on : 15 Jun 2026, 05:23:18
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Staff Member Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Search Staff Member</h1>
        
        <form action="SearchStaffMemberServlet.do" method="GET">
            <table>
                <tr>
                    <td>Staff Number: </td>
                    <td><input type="text" name="staffNumber" maxlength="7" pattern="[0-9]{7}" required="" /></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="SEARCH" /></td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
