<%-- 
    Document   : remove_staff_member
    Created on : 15 Jun 2026, 04:39:28
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Remove Staff Member Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Remove Staff Member</h1>
        
        <form action="RemoveStaffMemberServlet.do" method="POST">
            <table>
                <tr>
                    <td>Staff Number: </td>
                    <td><input type="text" name="staffNumber"  /></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="REMOVE" /></td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
