/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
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
 * @author NKULULEKO
 */
public class UpdateAssetStatusServlet extends HttpServlet {

    
    
    @EJB
    private AssetFacadeLocal afl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
         Long assetNumber = Long.parseLong(request.getParameter("assetNumber"));
         String assetStatus = request.getParameter("assetStatus");
        
        Asset asset = afl.find(assetNumber);
        asset.setStatus(assetStatus);
        afl.edit(asset);
        
        request.setAttribute("assetNumber", assetNumber);
        request.setAttribute("asset", asset);
        
        RequestDispatcher disp = request.getRequestDispatcher("update_asset_status_outcome.jsp");
        disp.forward(request, response);
    }


}
