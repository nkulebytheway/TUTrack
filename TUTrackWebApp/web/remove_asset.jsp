<%-- 
    Document   : delete_asset
    Created on : 14 Jun 2026, 11:55:10 AM
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Remove Asset Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Remove Asset</h1>
        
        <form action="RemoveAssetServlet.do" method="POST">
            <table>
                <tr>
                    <td>Asset Number: </td>
                    <td><input type="text" name="assetNumber"  /></td>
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
