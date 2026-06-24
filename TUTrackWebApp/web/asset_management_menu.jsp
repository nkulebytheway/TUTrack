<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Asset Management</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>

        <div class="menu-dashboard">

            <div class="dashboard-header">
                <h1>Asset Management</h1>
                <p>Manage and maintain organizational assets</p>
            </div>

            <div class="dashboard-grid">

                <a href="register_asset.jsp" class="dashboard-card">
                    <div class="card-icon">➕</div>
                    <h2>Register Asset</h2>
                    <p>Add a new asset to the inventory.</p>
                </a>

                <a href="view_all_assets.jsp" class="dashboard-card">
                    <div class="card-icon">📋</div>
                    <h2>View All Assets</h2>
                    <p>Display all registered assets.</p>
                </a>

                <a href="search_asset_number.jsp" class="dashboard-card">
                    <div class="card-icon">🔍</div>
                    <h2>Search by Number</h2>
                    <p>Find an asset using its asset number.</p>
                </a>

                <a href="search_asset_type.jsp" class="dashboard-card">
                    <div class="card-icon">💻</div>
                    <h2>Search by Type</h2>
                    <p>Find assets based on asset type.</p>
                </a>

                <a href="search_asset_type_status.jsp" class="dashboard-card">
                    <div class="card-icon">📂</div>
                    <h2>Type & Status Search</h2>
                    <p>Search assets by type and status.</p>
                </a>

                <a href="update_asset_status.jsp" class="dashboard-card">
                    <div class="card-icon">🔄</div>
                    <h2>Update Status</h2>
                    <p>Change the status of an asset.</p>
                </a>

                <a href="remove_asset.jsp" class="dashboard-card">
                    <div class="card-icon">🗑️</div>
                    <h2>Remove Asset</h2>
                    <p>Delete an asset from the system.</p>
                </a>

            </div>

            <div class="dashboard-footer">

                <a href="menu.jsp" class="access-btn">
                    Main Menu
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