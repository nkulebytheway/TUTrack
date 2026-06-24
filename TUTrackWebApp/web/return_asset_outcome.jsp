<%-- 
    Document   : return_asset_outcome
    Created on : 15 Jun 2026, 14:54:45
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.Asset"%>
<%@page import="za.ac.tut.entities.AssetIssue"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Return Asset Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Asset Returned Successfully</h1>
        <%
            AssetIssue issue = (AssetIssue)request.getAttribute("issue");
            Asset asset = (Asset)request.getAttribute("asset");
        %>
        
        <table border="1">

            <tr>
                <th colspan="2">
                    Return Details
                </th>
            </tr>

            <tr>
                <td>Asset Number</td>
                <td><%= asset.getId()%></td>
            </tr>

            <tr>
                <td>Manufacturer</td>
                <td><%= asset.getManufacturer()%></td>
            </tr>

            <tr>
                <td>Model</td>
                <td><%= asset.getModel()%></td>
            </tr>

            <tr>
                <td>Returned By</td>
                <td>
                    <%= issue.getStaffMember().getName()%>
                    <%= issue.getStaffMember().getSurname()%>
                </td>
            </tr>

            <tr>
                <td>Return Date</td>
                <td><%= issue.getReturnDate()%></td>
            </tr>

            <tr>
                <td>Condition</td>
                <td>
                    <%= issue.getConditionWhenReturned()%>
                </td>
            </tr>

            <tr>
                <td>Asset Status</td>
                <td><%= asset.getStatus()%></td>
            </tr>

        </table>

        <br>
        
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a> |
            <a href="ReturnAssetServlet.do">Return Another Asset</a>
        </div>
    </body>
</html>
