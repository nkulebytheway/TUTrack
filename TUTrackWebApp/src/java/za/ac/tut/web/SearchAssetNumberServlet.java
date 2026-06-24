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
 * @author user
 */
public class SearchAssetNumberServlet extends HttpServlet {

    @EJB
    private AssetFacadeLocal afl;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long assetNumber = Long.parseLong(request.getParameter("assetNumber"));
        
        Asset asset = afl.find(assetNumber);
        
        request.setAttribute("assetNumber", assetNumber);
        request.setAttribute("asset", asset);
        
        RequestDispatcher disp = request.getRequestDispatcher("search_asset_number_outcome.jsp");
        disp.forward(request, response);
    }


}
