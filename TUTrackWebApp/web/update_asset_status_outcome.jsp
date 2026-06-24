<%-- 
    Document   : update_asset_status_outcome
    Created on : 14 Jun 2026, 11:08:54 AM
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.Asset"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Asset Status Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Asset Updated</h1>
        <%
            Asset asset = (Asset)request.getAttribute("asset");
            
        %>
        
        <p>
            Asset number <b>[<%=asset.getId()%>]</b>'s status has been changed to <b>[<%=asset.getStatus()%>]</b>
        </p>
        
        
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
