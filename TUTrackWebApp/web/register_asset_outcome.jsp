<%-- 
    Document   : register_asset_outcome
    Created on : 10 Jun 2026, 3:08:31 PM
    Author     : user
--%>

<%@page import="za.ac.tut.entities.Asset"%>
<%@page import="java.util.Date"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register New Asset Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Asset Registered Successfully</h1>
        <%
            String assetType = (String)request.getAttribute("assetType");
            String serialNumber = (String)request.getAttribute("serialNumber");
            String manufacturer = (String)request.getAttribute("manufacturer");
            String model = (String)request.getAttribute("model");
            Date datePurchased = (Date)request.getAttribute("datePurchased");
            Date dateReceived = (Date)request.getAttribute("dateReceived");
            String assetStatus = (String)request.getAttribute("assetStatus");
            String building = (String)request.getAttribute("building");
            String officeNumber = (String)request.getAttribute("officeNumber");
            Long assetNumber = (Long)request.getAttribute("assetNumber");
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
