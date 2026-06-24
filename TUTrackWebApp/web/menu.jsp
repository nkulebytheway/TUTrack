<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>TUTrack Dashboard</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>

        <div class="menu-dashboard">

            <div class="dashboard-header">
                <h1>TUTrack Dashboard</h1>
                <p>Select a module to continue</p>
            </div>

            <div class="dashboard-grid">

                <a href="asset_management_menu.jsp" class="dashboard-card">
                    <div class="card-icon">💻</div>
                    <h2>Asset Management</h2>
                    <p>
                        Register, update, search and remove assets.
                    </p>
                </a>

                <a href="staff_management_menu.jsp" class="dashboard-card">
                    <div class="card-icon">👨‍💼</div>
                    <h2>Staff Management</h2>
                    <p>
                        Register and manage staff members.
                    </p>
                </a>

                <a href="asset_allocation_menu.jsp" class="dashboard-card">
                    <div class="card-icon">🔄</div>
                    <h2>Asset Allocation</h2>
                    <p>
                        Issue, return and transfer assets.
                    </p>
                </a>

                <a href="reports_and_monitoring_menu.jsp" class="dashboard-card">
                    <div class="card-icon">📊</div>
                    <h2>Reports & Monitoring</h2>
                    <p>
                        View reports, audit logs and lifecycle alerts.
                    </p>
                </a>

            </div>

            <div class="dashboard-footer">
                <a href="index.html" class="access-btn">
                    Return Home
                </a>
            </div>

        </div>

    </body>
</html>