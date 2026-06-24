<%-- 
    Document   : transfer_asset
    Created on : 16 Jun 2026, 02:11:18
    Author     : NKULULEKO
--%>

<%@page import="za.ac.tut.entities.StaffMember"%>
<%@page import="za.ac.tut.entities.AssetIssue"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Transfer Asset Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Transfer Asset</h1>
        <%
            List<AssetIssue> issuedAssets = (List<AssetIssue>)request.getAttribute("issuedAssets");
            List<StaffMember> staffMembers = (List<StaffMember>)request.getAttribute("staffMembers");
        %>
        
        <%
            String errorMessage =(String)request.getAttribute("errorMessage");

            if(errorMessage != null){
        %>

        <p class="danger">
            <%= errorMessage %>
        </p>

        <%
            }
        %>
        
        <form action="TransferAssetServlet.do" method="POST">

            <table>

                <tr>
                    <td>Current Asset Assignment:</td>
                    <td>
                        <select name="issueId" id="issueId" required>

                            <option value="">-- Select Asset Assignment --</option>

                            <%
                                if(issuedAssets != null){
                                    for(AssetIssue issue : issuedAssets){
                            %>

                            <option value="<%= issue.getId()%>" data-owner="<%= issue.getStaffMember().getId()%>">

                                <%= issue.getAsset().getId()%>
                                -
                                <%= issue.getAsset().getAssetType() %>
                                -
                                <%= issue.getAsset().getManufacturer()%>
                                <%= issue.getAsset().getModel()%>

                                (
                                <%= issue.getStaffMember().getName()%>
                                <%= issue.getStaffMember().getSurname()%>
                                )

                            </option>

                            <%
                                    }
                                }
                            %>

                        </select>
                    </td>
                </tr>

                <tr>
                    <td>Transfer To:</td>
                    <td>
                        <select name="newStaffId" id="newStaffId" required>

                            <option value="">-- Select Staff Member --</option>

                            <%
                                if(staffMembers != null){
                                    for(StaffMember s : staffMembers){
                            %>

                            <option value="<%= s.getId()%>">

                                <%= s.getId()%>
                                -
                                <%= s.getName()%>
                                <%= s.getSurname()%>
                                (
                                <%= s.getDepartment() %>
                                )

                            </option>
                            
                            <%
                                    }
                                }
                            %>

                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Asset Condition:</td>
                    <td>
                        <select name="condition" required>
                            <option value="Excellent">Excellent</option>
                            <option value="Good">Good</option>
                            <option value="Fair">Fair</option>
                            <option value="Damaged">Damaged</option>
                            <option value="Faulty">Faulty</option>
                            <option value="Under Repair">Under Repair</option>
                        </select>
                    </td>
                </tr>

                <tr>
                    <td>Transfer Reason:</td>
                    <td>
                        <select name="reason" required>
                            <option value="Department Reallocation">Department Reallocation</option>
                            <option value="Staff Relocation">Staff Relocation</option>
                            <option value="Replacement Device">Replacement Device</option>
                            <option value="Temporary Loan">Temporary Loan</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Transfer Date:</td>
                    <td>
                        <input type="datetime-local"
                               name="transferDate"
                               required />
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <input type="submit"
                               value="TRANSFER ASSET" />
                    </td>
                </tr>

            </table>

        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
        
        <script>

            document.getElementById("issueId").addEventListener("change", function(){

                var selectedIssue =
                    this.options[this.selectedIndex];

                var ownerId =
                    selectedIssue.getAttribute("data-owner");

                var staffDropdown =
                    document.getElementById("newStaffId");

                for(var i = 0; i < staffDropdown.options.length; i++){

                    var option = staffDropdown.options[i];

                    option.hidden = false;

                    if(option.value === ownerId){
                        option.hidden = true;
                    }
                }

                if(staffDropdown.value === ownerId){
                    staffDropdown.value = "";
                }

            });

        </script>
    </body>
</html>
