<%-- 
    Document   : register_asset
    Created on : 09 Jun 2026, 11:27:59 PM
    Author     : NKULULEKO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register New Asset Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Register New Asset</h1>
        <%
            String errorMessage = (String)request.getAttribute("errorMessage");

            if(errorMessage != null){
        %>
        
        <p class="danger">
            <%= errorMessage %>
        </p>

        <%
            }
        %>
        
        <form action="RegisterAssetServlet.do" method="POST" >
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
                    <td>Serial Number: </td>
                    <td><input type="text" name="serialNumber" required="" pattern="[0-9]+"/></td>
                </tr>
                <tr>
                    <td>Manufacturer: </td>
                    <td>
                        <select name="manufacturer">
                            <option value="Dell">Dell</option>
                            <option value="HP">HP</option>
                            <option value="Lenovo">Lenovo</option>
                            <option value="Apple">Apple</option>
                            <option value="Acer">Acer</option>
                            <option value="Asus">Asus</option>
                            <option value="MSI">MSI</option>
                            <option value="Samsung">Samsung</option>
                            <option value="Huawei">Huawei</option>
                            <option value="Toshiba">Toshiba</option>
                            <option value="Fujitsu">Fujitsu</option>
                            <option value="Microsoft">Microsoft</option>
                            <option value="Cisco">Cisco</option>
                            <option value="Juniper">Juniper</option>
                            <option value="Ubiquiti">Ubiquiti</option>
                            <option value="MikroTik">MikroTik</option>
                            <option value="Netgear">Netgear</option>
                            <option value="TP-Link">TP-Link</option>
                            <option value="D-Link">D-Link</option>
                            <option value="Fortinet">Fortinet</option>
                            <option value="Palo Alto Networks">Palo Alto Networks</option>
                            <option value="Epson">Epson</option>
                            <option value="Canon">Canon</option>
                            <option value="Brother">Brother</option>
                            <option value="Kyocera">Kyocera</option>
                            <option value="Ricoh">Ricoh</option>
                            <option value="Xerox">Xerox</option>
                            <option value="Lexmark">Lexmark</option>
                            <option value="LG">LG</option>
                            <option value="Sony">Sony</option>
                            <option value="ViewSonic">ViewSonic</option>
                            <option value="BenQ">BenQ</option>
                            <option value="Hikvision">Hikvision</option>
                            <option value="Dahua">Dahua</option>
                            <option value="APC">APC</option>
                            <option value="Eaton">Eaton</option>
                            <option value="Vertiv">Vertiv</option>
                            <option value="Seagate">Seagate</option>
                            <option value="Western Digital">Western Digital</option>
                            <option value="SanDisk">SanDisk</option>
                            <option value="Kingston">Kingston</option>
                            <option value="Other">Other</option>
                    </td>
                </tr>
                <tr>
                    <td>Model: </td>
                    <td><input type="text" name="model" required="" /></td>
                </tr>
                <tr>
                    <td>Purchase Date: </td>
                    <td><input type="datetime-local" name="purchaseDate" id="purchaseDate" required="" /></td>
                </tr>
                <tr>
                    <td>Received Date: </td>
                    <td><input type="datetime-local" name="receivedDate" id="receivedDate" required="" /></td>
                </tr>
                <tr>
                    <td>Asset status: </td>
                    <td>
                        <select name="assetStatus">
                            <option value="Available">Available</option>
                            <option value="Assigned">Assigned</option>
                            <option value="In Storage">In Storage</option>
                            <option value="Under Repair">Under Repair</option>
                            <option value="Damaged">Damaged</option>
                            <option value="Lost">Lost</option>
                            <option value="Stolen">Stolen</option>
                            <option value="Retired">Retired</option>
                            <option value="Disposed">Disposed</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Building: </td>
                    <td><input type="text" name="building" required=""/></td>
                </tr>
                <tr>
                    <td>Office Number: </td>
                    <td><input type="text" name="officeNumber" required="" "/></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="REGISTER" /></td>
                </tr>
            </table>
        </form>
        <div class="dashboard-footer">
            <a href="index.html">🏠 Home</a> |
            <a href="menu.jsp">📋 Main Menu</a>
        </div>
        <script>
            let today = new Date().toISOString().split('T')[0];

            document.getElementById("purchaseDate").setAttribute("max", today);
            document.getElementById("receivedDate").setAttribute("max", today);
        </script>
    </body>
</html>
