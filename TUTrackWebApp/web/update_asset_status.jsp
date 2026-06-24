<%-- 
    Document   : update_asset_status
    Created on : 14 Jun 2026, 10:53:09 AM
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Asset Status Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Update Asset Status</h1>
        
        <form action="UpdateAssetStatus.do" method="POST">
            <table>
                <tr>
                    <td>Asset Number: </td>
                    <td><input type="text" name="assetNumber" required="" pattern="[0-9]+" /></td>
                </tr>
                <tr>
                    <td>Asset Status </td>
                    <td>
                        <select name="assetStatus">
                            <option value="Available">Available</option>
                            <option value="Assigned">Assigned</option>
                            <option value="In Storage">In Storage</option>
                            <option value="Under Repair">Under Repair</option>
                            <option value="Damaged">Damaged</option>
                            <option value="Lost">Lost</option>
                            <option value="Stolen">Stolen</option>
                            <option value="Retired">Retired</option>
                            <option value="Disposed">Disposed</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="UPDATE" /></td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
