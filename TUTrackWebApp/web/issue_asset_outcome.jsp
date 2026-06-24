<%-- 
    Document   : issue_asset_outcome
    Created on : 14 Jun 2026, 4:16:06 PM
    Author     : NKULULEKO
--%>

<%@page import="java.util.Date"%>
<%@page import="za.ac.tut.entities.Asset"%>
<%@page import="za.ac.tut.entities.StaffMember"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Issue Asset Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <%
            StaffMember staff = (StaffMember)request.getAttribute("staff");
            Asset asset = (Asset)request.getAttribute("asset");
            Date issueDate = (Date)request.getAttribute("dateOfIssue");
        %>
        <h1>Asset Issued Successfully</h1>

<table border="1">
    <tr>
        <th colspan="2">Issue Details</th>
    </tr>

    <tr>
        <td>Staff Number</td>
        <td><%= staff.getId() %></td>
    </tr>

    <tr>
        <td>Staff Member</td>
        <td><%= staff.getName() %> <%= staff.getSurname() %></td>
    </tr>

    <tr>
        <td>Department</td>
        <td><%= staff.getDepartment() %></td>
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
        <td>Issue Date</td>
        <td><%= issueDate %></td>
    </tr>
</table>

<br>
<div class="dashboard-footer">
    <a href="index.html">🏠 Home</a> |
    <a href="menu.jsp">📋 Main Menu</a> |
    <a href="IssueAssetServlet.do">Issue Another Asset</a>
</div>


    </body>
</html>
