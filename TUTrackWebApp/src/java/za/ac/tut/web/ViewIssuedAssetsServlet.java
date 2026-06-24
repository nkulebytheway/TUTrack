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
import za.ac.tut.ejb.bl.AssetIssueFacadeLocal;
import za.ac.tut.entities.AssetIssue;

/**
 *
 * @author NKULULEKO
 */
public class ViewIssuedAssetsServlet extends HttpServlet {

    @EJB
    private AssetIssueFacadeLocal aifl;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<AssetIssue> issuedAssets = aifl.findIssuedAssets();

        request.setAttribute("issuedAssets", issuedAssets);

        RequestDispatcher disp = request.getRequestDispatcher("view_issued_assets.jsp");
        disp.forward(request, response);
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }


}
