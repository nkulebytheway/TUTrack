<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Reports & Monitoring</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>

        <div class="menu-dashboard">

            <div class="dashboard-header">
                <h1>Reports & Monitoring</h1>
                <p>Track, analyse, and monitor system activity</p>
            </div>

            <div class="dashboard-grid">

                <a href="ViewIssuedAssetsServlet.do" class="dashboard-card">
                    <div class="card-icon">📤</div>
                    <h2>Issued Assets</h2>
                    <p>View all assets currently issued to users.</p>
                </a>

                <a href="ViewAvailableAssetsServlet.do" class="dashboard-card">
                    <div class="card-icon">📦</div>
                    <h2>Available Assets</h2>
                    <p>Check assets currently in inventory.</p>
                </a>

                <a href="ViewAssetsNearingEndServlet.do" class="dashboard-card">
                    <div class="card-icon">⏳</div>
                    <h2>End of Lifespan</h2>
                    <p>Assets nearing end of useful life.</p>
                </a>

                <a href="ViewAuditLogsServlet.do" class="dashboard-card">
                    <div class="card-icon">📑</div>
                    <h2>Audit Logs</h2>
                    <p>View system activity and history logs.</p>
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