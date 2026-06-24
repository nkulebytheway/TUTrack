<%-- 
    Document   : issue_asset
    Created on : 14 Jun 2026, 2:12:13 PM
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.StaffMember"%>
<%@page import="za.ac.tut.entities.Asset"%>

<%
    List<StaffMember> staffList = (List<StaffMember>) request.getAttribute("staffList");
    List<Asset> assetList = (List<Asset>) request.getAttribute("assetList");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issue Asset</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<h1>Issue Asset</h1>

<form action="IssueAssetServlet.do" method="POST">

    <table>

        <!-- STAFF MEMBER DROPDOWN -->
        <tr>
            <td>Staff Member:</td>
            <td>
                <select name="staffId" required>
                    <option value="">-- Select Staff Member --</option>

                    <%
                        if (staffList != null) {
                            for (StaffMember s : staffList) {
                    %>
                        <option value="<%= s.getId() %>">
                            <%= s.getId() %> - <%= s.getName() %> <%= s.getSurname() %>
                        </option>
                    <%
                            }
                        }
                    %>

                </select>
            </td>
        </tr>

        <!-- ASSET DROPDOWN -->
        <tr>
            <td>Asset:</td>
            <td>
                <select name="assetId" required>
                    <option value="">-- Select Asset --</option>

                    <%
                        if (assetList != null) {
                            for (Asset a : assetList) {
                    %>
                        <option value="<%= a.getId() %>">
                            <%= a.getId() %> - <%= a.getManufacturer() %> <%= a.getModel() %>
                        </option>
                    <%
                            }
                        }
                    %>

                </select>
            </td>
        </tr>

        <!-- ISSUE DATE -->
        <tr>
            <td>Issue Date:</td>
            <td>
                <input type="datetime-local" name="issueDate" id="issueDate" required />
            </td>
        </tr>

        <!-- EXPECTED RETURN DATE -->
        <tr>
            <td>Expected Return Date:</td>
            <td>
                <input type="datetime-local" name="expectedReturnDate" id="expectedReturnDate" required="" />
            </td>
        </tr>

        <!-- SUBMIT -->
        <tr>
            <td></td>
            <td>
                <input type="submit" value="ISSUE ASSET" />
            </td>
        </tr>

    </table>
                    
</form>

<div class="dashboard-footer">
    <a href="index.html">🏠 Home</a> |
    <a href="menu.jsp">📋 Main Menu</a>
</div>

<script>
    function getLocalDateTime() {
        const now = new Date();
        now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
        return now.toISOString().slice(0, 16);
    }

    const issueDateInput = document.getElementById("issueDate");
    const returnDateInput = document.getElementById("expectedReturnDate");

    const now = getLocalDateTime();

    // ISSUE DATE: cannot be in the past
    issueDateInput.setAttribute("min", now);

    // RETURN DATE: cannot be in the past initially
    returnDateInput.setAttribute("min", now);

    // RETURN DATE must always be after ISSUE DATE
    issueDateInput.addEventListener("change", function () {
        returnDateInput.setAttribute("min", this.value);
    });
</script>
</body>
</html>