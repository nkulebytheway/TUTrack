<%-- 
    Document   : return_asset
    Created on : 15 Jun 2026, 13:58:02
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.AssetIssue"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Return Asset Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Return Asset</h1>
        <%
            List<AssetIssue> issueList = (List<AssetIssue>)request.getAttribute("issueList");
        %>
        <form action="ReturnAssetServlet.do" method="POST">
            <table>
                <tr>
                    <td>Issued Asset: </td>
                    <td>
                        <select name="issuedId" required>
                            <option value="">-- Select Asset -- </option>
                            <%
                                if(issueList != null){
                                    for(AssetIssue issue : issueList){
                               
                            %>
                            <option value="<%=issue.getId()%>">
                                <%=issue.getAsset().getId()%>
                                -
                                <%= issue.getAsset().getAssetType() %>
                                -
                                <%= issue.getAsset().getManufacturer()%>
                                <%= issue.getAsset().getModel()%>
                                -
                                <%= issue.getStaffMember().getName()%>
                                <%= issue.getStaffMember().getSurname()%>
                            </option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Return Date: </td>
                    <td><input type="datetime-local" name="returnDate" /></td>
                </tr>
                <tr>
                    <td>Condition When Returned: </td>
                    <td>
                        <select name="conditionWhenReturned">
                            <option>Excellent</option>
                            <option>Good</option>
                            <option>Fair</option>
                            <option>Damaged</option>
                            <option>Needs Repair</option>
                            <option>Missing Accessories</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Remarks: </td>
                    <td>
                        <textarea name="remarks" rows="4" cols="30"></textarea>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="RETURN ASSET" />
                    </td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
