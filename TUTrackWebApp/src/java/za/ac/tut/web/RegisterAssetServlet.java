/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.ejb.bl.AssetFacadeLocal;
import za.ac.tut.entities.Asset;

/**
 *
 * @author user
 */
public class RegisterAssetServlet extends HttpServlet {

    @EJB
    private AssetFacadeLocal afl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        
        try {
            String assetType = request.getParameter("assetType");
            String serialNumber = request.getParameter("serialNumber");
            String manufacturer = request.getParameter("manufacturer");
            String model = request.getParameter("model");
            String purchaseDate = request.getParameter("purchaseDate");
            SimpleDateFormat dt = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Date datePurchased = dt.parse(purchaseDate);
            String receivedDate = request.getParameter("receivedDate");
            Date dateReceived = dt.parse(receivedDate);
            String assetStatus = request.getParameter("assetStatus");
            String building = request.getParameter("building");
            String officeNumber = request.getParameter("officeNumber");
            
            Asset asset = new Asset();
            
            Asset existingAsset = afl.findAssetBySerialNumber(serialNumber);
            
            if(existingAsset != null){
                request.setAttribute("errorMessage", "Serial number '" +
                serialNumber + "' already exists. Please use a unique serial number.");
                
                
                RequestDispatcher disp = request.getRequestDispatcher("register_asset.jsp");
                disp.forward(request, response);
                return;
            }
            
            asset.setAssetType(assetType);
            asset.setSerialNumber(serialNumber);
            asset.setManufacturer(manufacturer);
            asset.setModel(model);
            asset.setPurchaseDate(datePurchased);
            asset.setReceivedDate(dateReceived);
            asset.setStatus(assetStatus);
            asset.setBuilding(building);
            asset.setOfficeNumber(officeNumber);
            
            //calculating expiry date
            Calendar cal = Calendar.getInstance();
            cal.setTime(dateReceived);
            cal.add(Calendar.YEAR, asset.getLifespanYears());

            asset.setExpiryDate(cal.getTime());
            
            afl.create(asset);
            
            Long assetNumber = asset.getId();
            
            request.setAttribute("assetNumber", assetNumber);
            request.setAttribute("assetType", assetType);
            request.setAttribute("serialNumber", serialNumber);
            request.setAttribute("manufacturer", manufacturer);
            request.setAttribute("model", model);
            request.setAttribute("datePurchased", datePurchased);
            request.setAttribute("dateReceived", dateReceived);
            request.setAttribute("assetStatus", assetStatus);
            request.setAttribute("building", building);
            request.setAttribute("officeNumber", officeNumber);
            
            RequestDispatcher disp = request.getRequestDispatcher("register_asset_outcome.jsp");
            disp.forward(request, response);
        } catch (ParseException ex) {
            Logger.getLogger(RegisterAssetServlet.class.getName()).log(Level.SEVERE, null, ex);
            
            RequestDispatcher disp = request.getRequestDispatcher("register_asset.jsp");
            disp.forward(request, response);
        }
        
        
        
        
    }
}
