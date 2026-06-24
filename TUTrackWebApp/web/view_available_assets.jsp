<%-- 
    Document   : view_available_assets
    Created on : 16 Jun 2026, 22:07:45
    Author     : NKULULEKO
--%>

<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.Asset"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Available Assets Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Available Assets</h1>
        
        
        <%
            List<Asset> assets = (List<Asset>)request.getAttribute("assets");
        %>
        
        <table border="1">
            <%
                if(assets != null && !assets.isEmpty()) {

                    for(Asset asset : assets) {
            %>
            <tr>
                <td>Asset Number: </td>
                <td><%= asset.getId() %></td>
            </tr>
            <tr>
                <td>Asset Type: </td>
                <td><%= asset.getAssetType() %></td>
            </tr>
            <tr>
                <td>Manufacturer: </td>
                <td><%= asset.getManufacturer() %></td>
            </tr>
            <tr>
                <td>Model: </td>
                <td><%= asset.getModel() %></td>
            </tr>
            <tr>
                <td>Building: </td>
                <td><%= asset.getBuilding() %></td>
            </tr>
            <tr>
                <td>Office: </td>
                <td><%= asset.getOfficeNumber() %></td>
            </tr>
            <tr>
                <td>Status: </td>
                <td><%= asset.getStatus() %></td>
            </tr>
            
            <%
                    }
                } else {
            %>

            <tr>
                <td colspan="7">
                    No available assets found.
                </td>
            </tr>

            <%
                }
            %>
        </table>
        
        <br>

        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
