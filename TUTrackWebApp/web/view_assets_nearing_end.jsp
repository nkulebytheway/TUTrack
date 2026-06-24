<%-- 
    Document   : view_assets_nearing_end
    Created on : 16 Jun 2026, 23:18:42
    Author     : NKULULEKO
--%>

<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.Asset"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Assets Nearing End Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Assets Nearing End of Lifespan</h1>
        <%
            List<Asset> assets = (List<Asset>) request.getAttribute("assets");
            Map<Long, String> statuses = (Map<Long, String>)request.getAttribute("statuses");
        %>
        
        <%
            if (assets == null || assets.isEmpty()) {
        %>

                <p>No assets are nearing the end of their lifespan.</p>

        <%
            } else {
        %>
        
        <table border="1">
            <%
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
                <td>Received Date: </td>
                <td><%= asset.getReceivedDate() %></td>
            </tr>
            <tr>
                <td>Expiry Date: </td>
                <td><%= asset.getExpiryDate()%></td>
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
            <tr>
                <td>Lifecycle Status:</td>
                <td>
                    <%= statuses.get(asset.getId()) %>
                </td>
            </tr>
            
            <%
                }
            %>

            
        </table>
        <%
            }
        %>
        <br>

        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
