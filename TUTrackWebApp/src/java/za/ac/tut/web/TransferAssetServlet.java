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
import za.ac.tut.ejb.bl.StaffMemberFacadeLocal;
import za.ac.tut.entities.Asset;
import za.ac.tut.entities.AssetIssue;
import za.ac.tut.entities.StaffMember;

/**
 *
 * @author NKULULEKO
 */
public class TransferAssetServlet extends HttpServlet {

    

    @EJB
    private AssetIssueFacadeLocal aifl;

    @EJB
    private StaffMemberFacadeLocal sfl;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         
        List<StaffMember> staffMembers = sfl.findAll();
        List<AssetIssue> issuedAssets = aifl.findIssuedAssets();

        request.setAttribute("issuedAssets", issuedAssets);
        request.setAttribute("staffMembers", staffMembers);

        RequestDispatcher disp = request.getRequestDispatcher("transfer_asset.jsp");
        disp.forward(request, response);
        
    }

    @EJB
    private AssetFacadeLocal afl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            Long issueId =Long.parseLong(request.getParameter("issueId"));
            Long newStaffId = Long.parseLong(request.getParameter("newStaffId"));
            String transferDateStr = request.getParameter("transferDate");
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Date transferDate = sdf.parse(transferDateStr);
            String condition = request.getParameter("condition");
            String reason = request.getParameter("reason");
            
            AssetIssue currentIssue = aifl.find(issueId);
            
            //Block transfer of damaged/faulty assets
            
            if(condition.equals("Damaged") || condition.equals("Faulty")|| condition.equals("Under Repair")){

                request.setAttribute("errorMessage","This asset cannot be transferred because its condition is "+ condition +
                        ". Please repair or inspect the asset first.");

                doGet(request, response);
                return;
            }
            
            StaffMember newStaff = sfl.find(newStaffId);
            
            //Prevent transferring to the same staff member
            
            StaffMember oldStaff = currentIssue.getStaffMember();

            if(oldStaff.getId().equals(newStaff.getId())){

                request.setAttribute("errorMessage","Asset is already assigned to this staff member.");

                doGet(request, response);
                return;
            }
            
            Asset asset = currentIssue.getAsset();
            
            
            
            // Close old issue & Save the condition for accountability
            currentIssue.setReturnDate(transferDate);
            currentIssue.setActive(false);
            currentIssue.setConditionWhenReturned(condition);
            currentIssue.setRemarks("Transferred to " + newStaff.getName() + " "
                    + newStaff.getSurname()
                    + ". Reason: " + reason);
            
            aifl.edit(currentIssue);
            
            // Create new issue
            AssetIssue newIssue = new AssetIssue();
            newIssue.setAsset(asset);
            newIssue.setStaffMember(newStaff);
            newIssue.setIssueDate(transferDate);
            newIssue.setConditionWhenIssued(condition);
            newIssue.setRemarks("Received via transfer. Reason: " + reason);
            newIssue.setActive(true);
            
            aifl.create(newIssue);
            
            request.setAttribute("asset", asset);
            request.setAttribute("oldStaff", oldStaff);
            request.setAttribute("newStaff", newStaff);
            request.setAttribute("transferDate", transferDate);
            
            RequestDispatcher disp = request.getRequestDispatcher("transfer_asset_outcome.jsp");
            disp.forward(request, response);
        } catch (ParseException ex) {
            Logger.getLogger(TransferAssetServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }


}
