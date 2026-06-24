/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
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
public class SearchAssetTypeStatusServlet extends HttpServlet {

    @EJB
    private AssetFacadeLocal afl;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         String assetType = request.getParameter("assetType");
         String assetStatus = request.getParameter("assetStatus");
        
        List<Asset> assets = afl.findAssetTypeStatus(assetType, assetStatus);
        
        request.setAttribute("assetType", assetType);
        request.setAttribute("assetStatus", assetStatus);
        request.setAttribute("assets", assets);
        
        RequestDispatcher disp = request.getRequestDispatcher("search_asset_type_status_outcome.jsp");
        disp.forward(request, response);
    }

}
