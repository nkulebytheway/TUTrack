<%-- 
    Document   : remove_asset_outcome
    Created on : 14 Jun 2026, 12:05:09 PM
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.Asset"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Remove Asset Outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Asset Removed Successfully</h1>
        
        <%
            Asset asset = (Asset)request.getAttribute("asset");
            
        %>
        
        <p>
            Asset number <b>[<%=asset.getId()%>]</b> has been removed from the database.
        </p>
        
        
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
