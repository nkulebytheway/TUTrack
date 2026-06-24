<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Asset Allocation Menu</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>

        <div class="menu-dashboard">

            <div class="dashboard-header">
                <h1>Asset Allocation</h1>
                <p>Manage asset issuing, returns, and transfers</p>
            </div>

            <div class="dashboard-grid">

                <a href="IssueAssetServlet.do" class="dashboard-card">
                    <div class="card-icon">📤</div>
                    <h2>Issue Asset</h2>
                    <p>Assign an asset to a user or department.</p>
                </a>

                <a href="ReturnAssetServlet.do" class="dashboard-card">
                    <div class="card-icon">📥</div>
                    <h2>Return Asset</h2>
                    <p>Process returned assets back into inventory.</p>
                </a>

                <a href="TransferAssetServlet.do" class="dashboard-card">
                    <div class="card-icon">🔁</div>
                    <h2>Transfer Asset</h2>
                    <p>Move assets between departments or users.</p>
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