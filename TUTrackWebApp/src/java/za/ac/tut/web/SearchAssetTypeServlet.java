/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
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
 * @author user
 */
public class SearchAssetTypeServlet extends HttpServlet {

    @EJB
    private AssetFacadeLocal afl;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String assetType = request.getParameter("assetType");
        
        List<Asset> assets = afl.findAssetType(assetType);
        
        request.setAttribute("assetType", assetType);
        request.setAttribute("assets", assets);
        
        RequestDispatcher disp = request.getRequestDispatcher("search_asset_type_outcome.jsp");
        disp.forward(request, response);
    }


}
