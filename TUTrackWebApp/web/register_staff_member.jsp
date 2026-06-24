<%-- 
    Document   : register_staff_member
    Created on : 14 Jun 2026, 12:30:18 PM
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Staff Member Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Register Staff Member</h1>
        
        <form action="RegisterStaffMemberServlet.do" method="POST">
            <table>
                <tr>
                    <td>Staff Number: </td>
                    <td><input type="text" name="staffNumber" maxlength="7" pattern="[0-9]{7}" required=""></td>
                </tr>
                <tr>
                    <td>Name(s): </td>
                    <td><input type="text" name="name" placeholder="e.g Nkululeko" required=""></td>
                </tr>
                <tr>
                    <td>Surname: </td>
                    <td><input type="text" name="surname" placeholder="e.g Buthelezi" required=""></td>
                </tr>
                <tr>
                    <td>Email: </td>
                    <td><input type="email" name="email" required placeholder="buthelezin@tut.ac.za"/></td>
                </tr>
                <tr>
                    <td>Department: </td>
                    <td>
                        <select name="department">
                            <option>Information Technology Services</option>
                            <option>Faculty of Economics and Finance</option>
                            <option>Faculty of Engineering and the Built Environment</option>
                            <option>Faculty of Humanities</option>
                            <option>Faculty of Information and Communication Technology</option>
                            <option>Faculty of Management Sciences</option>
                            <option>Faculty of Science</option>
                            <option>Faculty of Arts and Design</option>
                            <option>Library Services</option>
                            <option>Student Affairs</option>
                            <option>Finance Department</option>
                            <option>Human Resources</option>
                            <option>Supply Chain Management</option>
                            <option>Facilities Management</option>
                            <option>Campus Security</option>
                            <option>Marketing and Communication</option>
                            <option>Research and Innovation</option>
                            <option>Academic Administration</option>
                            <option>Examinations Department</option>
                            <option>Residence Management</option>
                            <option>Health and Wellness Clinic</option>
                            <option>Campus Management</option>
                            <option>Other</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="REGISTER"  /></td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
