<%-- 
    Document   : view_issued_assets
    Created on : 16 Jun 2026, 17:35:56
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.AssetIssue"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Issued Assets Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Currently Issued Assets</h1>
        <%
            List<AssetIssue> issuedAssets = (List<AssetIssue>)request.getAttribute("issuedAssets");
        %>
        <table>
            <%
                if(issuedAssets != null && !issuedAssets.isEmpty()) {

                    for(AssetIssue issue : issuedAssets) {
            %>
            <tr>
                <td>Asset Number: </td>
                <td><%= issue.getAsset().getId() %></td>
            </tr>
            <tr>
                <td>Asset Type: </td>
                <td><%= issue.getAsset().getAssetType() %></td>
            </tr>
            <tr>
                <td>Manufacturer: </td>
                <td><%= issue.getAsset().getManufacturer() %></td>
            </tr>
            <tr>
                <td>Model: </td>
                <td><%= issue.getAsset().getModel() %></td>
            </tr>
            <tr>
                <td>Issued To: </td>
                <td>
                    <%= issue.getStaffMember().getId() %> -
                    <%= issue.getStaffMember().getName() %>
                    <%= issue.getStaffMember().getSurname() %>
                </td>
            </tr>
            <tr>
                <td>Department: </td>
                <td><%=issue.getStaffMember().getDepartment()%></td>
            </tr>
            <tr>
                <td>Issue Date: </td>
                <td><%= issue.getIssueDate() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="7">
                    No assets are currently issued.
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
