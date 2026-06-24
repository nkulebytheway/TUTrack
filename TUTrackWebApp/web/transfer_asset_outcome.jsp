<%-- 
    Document   : transfer_asset_outcome
    Created on : 16 Jun 2026, 02:57:27
    Author     : NKULULEKO
--%>

<%@page import="java.util.Date"%>
<%@page import="za.ac.tut.entities.StaffMember"%>
<%@page import="za.ac.tut.entities.Asset"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Transfer Asset Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Asset Transferred Successfully</h1>
        <%
            Asset asset = (Asset) request.getAttribute("asset");
            StaffMember oldStaff = (StaffMember) request.getAttribute("oldStaff");
            StaffMember newStaff = (StaffMember) request.getAttribute("newStaff");
            Date transferDate = (Date) request.getAttribute("transferDate");
        %>
        <table border="1">

            <tr>
                <th colspan="2">Transfer Details</th>
            </tr>

            <tr>
                <td>Asset Number</td>
                <td><%= asset.getId() %></td>
            </tr>

            <tr>
                <td>Asset Type</td>
                <td><%= asset.getAssetType() %></td>
            </tr>

            <tr>
                <td>Manufacturer</td>
                <td><%= asset.getManufacturer() %></td>
            </tr>

            <tr>
                <td>Model</td>
                <td><%= asset.getModel() %></td>
            </tr>

            <tr>
                <td>Previous Holder</td>
                <td>
                    <%= oldStaff.getId() %> -
                    <%= oldStaff.getName() %>
                    <%= oldStaff.getSurname() %>
                </td>
            </tr>

            <tr>
                <td>New Holder</td>
                <td>
                    <%= newStaff.getId() %> -
                    <%= newStaff.getName() %>
                    <%= newStaff.getSurname() %>
                </td>
            </tr>

            <tr>
                <td>Transfer Date</td>
                <td><%= transferDate %></td>
            </tr>

        </table>

        <br>

        <a href="TransferAssetServlet.do">Transfer Another Asset</a>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a> |
            <a href="TransferAssetServlet.do">Transfer Another Asset</a>
        </div>
        
    </body>
</html>
