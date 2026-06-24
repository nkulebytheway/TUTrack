<%-- 
    Document   : search_asset_number_outcome
    Created on : 11 Jun 2026, 2:56:04 PM
    Author     : user
--%>

<%@page import="java.util.Date"%>
<%@page import="za.ac.tut.entities.Asset"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Asset by Asset Number Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Asset Found</h1>
        
        <%
            Asset asset = (Asset)request.getAttribute("asset");
            Long assetNumber = (Long)request.getAttribute("assetNumber");
            String assetType = asset.getAssetType();
            String serialNumber = asset.getSerialNumber();
            String manufacturer = asset.getManufacturer();
            String model = asset.getModel();
            Date datePurchased = asset.getPurchaseDate();
            Date dateReceived = asset.getReceivedDate();
            String assetStatus = asset.getAssetType();
            String building = asset.getBuilding();
            String officeNumber = asset.getOfficeNumber();
            
        %>
        
        <table border="1">
            <tr>
                <td>Asset Number: </td>
                <td><%=assetNumber%></td>
            </tr>
            <tr>
                <td>Asset Type: </td>
                <td><%=assetType%></td>
            </tr>
            <tr>
                <td>Serial Number: </td>
                <td><%=serialNumber%></td>
            </tr>
            <tr>
                <td>Manufacturer: </td>
                <td><%=manufacturer%></td>
            </tr>
            <tr>
                <td>Model: </td>
                <td><%=model%></td>
            </tr>
            <tr>
                <td>Date Purchased: </td>
                <td><%=datePurchased%></td>
            </tr>
            <tr>
                <td>Date Received: </td>
                <td><%=dateReceived%></td>
            </tr>
            <tr>
                <td>Asset Status: </td>
                <td><%=assetStatus%></td>
            </tr>
            <tr>
                <td>Building: </td>
                <td><%=building%></td>
            </tr>
            <tr>
                <td>Office Number: </td>
                <td><%=officeNumber%></td>
            </tr>
        </table>
        
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
