<%-- 
    Document   : search_asset_type
    Created on : 11 Jun 2026, 3:18:50 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Asset Type Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Search Asset Type</h1>
        
        <form action="SearchAssetTypeServlet.do" method="GET">
            <table>
                <tr>
                    <td>Asset Type: </td>
                    <td>
                        <select name="assetType">
                            <option value="Laptop">Laptop</option>
                            <option value="Desktop Computer">Desktop Computer</option>
                            <option value="Monitor">Monitor</option>
                            <option value="Printer">Printer</option>
                            <option value="Scanner">Scanner</option>
                            <option value="Photocopier">Photocopier</option>
                            <option value="Projector">Projector</option>
                            <option value="Interactive Whiteboard">Interactive Whiteboard</option>
                            <option value="Tablet">Tablet</option>
                            <option value="Smartphone">Smartphone</option>
                            <option value="Telephone">Telephone</option>
                            <option value="VoIP Phone">VoIP Phone</option>
                            <option value="Server">Server</option>
                            <option value="Router">Router</option>
                            <option value="Switch">Switch</option>
                            <option value="Wireless Access Point">Wireless Access Point</option>
                            <option value="Firewall Appliance">Firewall Appliance</option>
                            <option value="Network Rack">Network Rack</option>
                            <option value="UPS">UPS</option>
                            <option value="Battery Backup">Battery Backup</option>
                            <option value="External Hard Drive">External Hard Drive</option>
                            <option value="NAS Storage">NAS Storage</option>
                            <option value="USB Flash Drive">USB Flash Drive</option>
                            <option value="Webcam">Webcam</option>
                            <option value="Microphone">Microphone</option>
                            <option value="Speaker">Speaker</option>
                            <option value="Headset">Headset</option>
                            <option value="Keyboard">Keyboard</option>
                            <option value="Mouse">Mouse</option>
                            <option value="Docking Station">Docking Station</option>
                            <option value="Graphics Tablet">Graphics Tablet</option>
                            <option value="CCTV Camera">CCTV Camera</option>
                            <option value="Biometric Scanner">Biometric Scanner</option>
                            <option value="Barcode Scanner">Barcode Scanner</option>
                            <option value="POS Device">POS Device</option>
                            <option value="Smart TV">Smart TV</option>
                            <option value="Display Screen">Display Screen</option>
                            <option value="Power Supply Unit">Power Supply Unit</option>
                            <option value="Generator">Generator</option>
                            <option value="Other">Other</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="SEARCH" /></td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
    </body>
</html>
