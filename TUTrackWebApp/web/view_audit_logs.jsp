<%-- 
    Document   : view_audit_logs
    Created on : 18 Jun 2026, 04:10:20
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.AssetAuditLog"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Asset Audit Logs Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Asset  Audit Logs</h1>
        
        <%
            List<AssetAuditLog> logs = (List<AssetAuditLog>) request.getAttribute("logs");
        %>
        
        <%
            if (logs == null || logs.isEmpty()) {
        %>
            <p>No audit logs found.</p>
        <%
            } else {
        %>

        <table border="1">
            <%
                for (AssetAuditLog log : logs) {
            %>
            <tr>
                <td>Log ID: </td>
                <td><%= log.getId() %></td>
            </tr>
            <tr>
                <td>Asset: </td>
                <td><%= log.getAsset().getId() %> - <%= log.getAsset().getAssetType() %></td>
            </tr>
            <tr>
                <td>Action: </td>
                <td><%= log.getAction() %></td>
            </tr>
            <tr>
                <td>Date: </td>
                <td><%= log.getActionDate() %></td>
            </tr>
            <tr>
                <td>Staff: </td>
                <td>
                    <%= (log.getStaffMember() != null)
                    ? log.getStaffMember().getName() + " " + log.getStaffMember().getSurname()
                    : "SYSTEM" %>
                </td>
            </tr>
            <tr>
                <td>Description: </td>
                <td><%= log.getDescription()%></td>
            </tr>
            <%
                }
            %>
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
