/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.ejb.bl.AssetFacadeLocal;
import za.ac.tut.ejb.bl.AssetIssueFacadeLocal;
import za.ac.tut.entities.Asset;
import za.ac.tut.entities.AssetIssue;

/**
 *
 * @author NKULULEKO
 */
public class ReturnAssetServlet extends HttpServlet {

    @EJB
    private AssetIssueFacadeLocal aifl;
    @EJB
    private AssetFacadeLocal afl;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<AssetIssue> issueList = aifl.findIssuedAssets();

        request.setAttribute("issueList", issueList);

        RequestDispatcher disp = request.getRequestDispatcher("return_asset.jsp");
        disp.forward(request, response);
        
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            Long issueId = Long.parseLong(request.getParameter("issuedId"));
            String returnDateStr = request.getParameter("returnDate");
            String condition = request.getParameter("conditionWhenReturned");
            String remarks = request.getParameter("remarks");
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Date returnDate = sdf.parse(returnDateStr);
            
            AssetIssue issue = aifl.find(issueId);
            
            issue.setReturnDate(returnDate);
            issue.setConditionWhenReturned(condition);
            issue.setRemarks(remarks);
            
            aifl.edit(issue);
            
            Asset asset = issue.getAsset();
            
            if(condition.equals("Damaged")
                    || condition.equals("Needs Repair")) {
                
                asset.setStatus("Under Repair");
                
            } else {
                
                asset.setStatus("Available");
            }
            
            afl.edit(asset);
            
            request.setAttribute("issue", issue);
            request.setAttribute("asset", asset);
            
            RequestDispatcher disp = request.getRequestDispatcher("return_asset_outcome.jsp");
            disp.forward(request, response);
        } catch (ParseException ex) {
            Logger.getLogger(ReturnAssetServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }


}
