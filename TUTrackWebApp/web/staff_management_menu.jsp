<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Staff Management Menu</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>

        <div class="menu-dashboard">

            <div class="dashboard-header">
                <h1>Staff Management</h1>
                <p>Manage staff records and operations</p>
            </div>

            <div class="dashboard-grid">

                <a href="register_staff_member.jsp" class="dashboard-card">
                    <div class="card-icon">➕</div>
                    <h2>Register Staff</h2>
                    <p>Add a new staff member to the system.</p>
                </a>

                <a href="search_staff_member.jsp" class="dashboard-card">
                    <div class="card-icon">🔍</div>
                    <h2>Search Staff</h2>
                    <p>Find staff members by name or details.</p>
                </a>

                <a href="view_all_staff_members.jsp" class="dashboard-card">
                    <div class="card-icon">👥</div>
                    <h2>View All Staff</h2>
                    <p>Display all registered staff members.</p>
                </a>

                <a href="remove_staff_member.jsp" class="dashboard-card">
                    <div class="card-icon">🗑️</div>
                    <h2>Remove Staff</h2>
                    <p>Delete staff records from the system.</p>
                </a>

            </div>

            <div class="dashboard-footer">

                <a href="index.html" class="access-btn">
                    Home
                </a>

                &nbsp;&nbsp;

                <div class="dashboard-footer">
                    <a href="index.html">🏠 Home</a> |
                    <a href="menu.jsp">📋 Main Menu</a>
                </div>

            </div>

        </div>

    </body>
</html>