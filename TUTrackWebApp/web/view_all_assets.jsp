<%-- 
    Document   : view_all_assets
    Created on : 11 Jun 2026, 11:40:27 AM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View All Assets Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>View All Assets</h1>
        
        <form action="ViewAllAssetsServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="VIEW ALL ASSETS"  /></td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
