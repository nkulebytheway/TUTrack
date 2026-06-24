<%-- 
    Document   : search_asset_number
    Created on : 11 Jun 2026, 12:16:27 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Asset by Asset Number Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Search Asset by Asset Number</h1>
        
        <form action="SearchAssetNumberServlet.do" method="GET">
            <table>
                <tr>
                    <td>Asset Number: </td>
                    <td><input type="text" name="assetNumber" required pattern="[0-9]+"/></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="SEARCH ASSET" /></td>
                </tr>
            </table>
        </form>
        
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
