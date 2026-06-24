<%-- 
    Document   : search_asset_type_status_outcome
    Created on : 21 Jun 2026, 10:16:07
    Author     : NKULULEKO
--%>

<%@page import="java.util.List"%>
<%@page import="java.util.Date"%>
<%@page import="za.ac.tut.entities.Asset"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Asset Type And Status Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Assets Found</h1>
        
        <%
            //String assetType = (String)request.getAttribute("assetType");
            List<Asset> assets = (List<Asset>)request.getAttribute("assets");
        %>
        
        <table border="1">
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
                <td colspan="2" style="background:#003366;"></td>
            </tr>
            <%
                }
            %>
        </table>
        
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
