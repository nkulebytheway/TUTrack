<%-- 
    Document   : view_all_assets_outcome
    Created on : 11 Jun 2026, 11:56:07 AM
    Author     : user
--%>

<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.Asset"%>
<%@page import="za.ac.tut.entities.Asset"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View All Assets Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Found Assets</h1>
        <%
            List<Asset> assets = (List<Asset>)request.getAttribute("assets");
        %>
        <%
                for(int i=0; i<assets.size(); i++){
                    Asset asset = assets.get(i);
                    String assetType = asset.getAssetType();
                    String serialNumber = asset.getSerialNumber();
                    String manufacturer = asset.getManufacturer();
                    String model = asset.getModel();
                    Date datePurchased = asset.getPurchaseDate();
                    Date dateReceived = asset.getReceivedDate();
                    String assetStatus = asset.getStatus();
                    String building = asset.getBuilding();
                    String officeNumber = asset.getOfficeNumber();
                    Long assetNumber = asset.getId();
                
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
            <tr>
            <br>
            </tr>
            
        </table>
        <%
                }
        %>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
