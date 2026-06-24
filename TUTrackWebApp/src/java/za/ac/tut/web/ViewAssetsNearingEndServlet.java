/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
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
public class ViewAssetsNearingEndServlet extends HttpServlet {

    @EJB
    private AssetFacadeLocal afl;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Asset> assets = afl.findAssetsNearingEndOfLife();

        Map<Long, String> statuses = new HashMap<>();

        for(Asset asset : assets){
            statuses.put(asset.getId(), afl.calculateLifecycleStatus(asset));
        }

        request.setAttribute("assets", assets);
        request.setAttribute("statuses", statuses);

        RequestDispatcher disp = request.getRequestDispatcher("view_assets_nearing_end.jsp");
        disp.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    

}
