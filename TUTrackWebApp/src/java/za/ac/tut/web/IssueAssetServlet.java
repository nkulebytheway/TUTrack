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
import za.ac.tut.ejb.bl.AssetAuditLogFacadeLocal;
import za.ac.tut.ejb.bl.AssetFacadeLocal;
import za.ac.tut.ejb.bl.AssetIssueFacadeLocal;
import za.ac.tut.ejb.bl.StaffMemberFacadeLocal;
import za.ac.tut.entities.Asset;
import za.ac.tut.entities.AssetAuditLog;
import za.ac.tut.entities.AssetIssue;
import za.ac.tut.entities.StaffMember;

/**
 *
 * @author NKULULEKO
 */
public class IssueAssetServlet extends HttpServlet {

@EJB
private StaffMemberFacadeLocal sfl;

@EJB
private AssetFacadeLocal afl;

@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    List<StaffMember> staffList = sfl.findAll();
    List<Asset> assetList = afl.findAvailableAssets();

    request.setAttribute("staffList", staffList);
    request.setAttribute("assetList", assetList);

    RequestDispatcher disp = request.getRequestDispatcher("issue_asset.jsp");
    disp.forward(request, response);
}

@EJB
private AssetIssueFacadeLocal aifl;
@EJB
private AssetAuditLogFacadeLocal auditFacade; 
@Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    
    try {
        Long staffId = Long.parseLong(request.getParameter("staffId"));
        Long assetId = Long.parseLong(request.getParameter("assetId"));
        String issueDate = request.getParameter("issueDate");
        SimpleDateFormat dt = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
        Date dateOfIssue = dt.parse(issueDate);
        String expectedReturnDate = request.getParameter("expectedReturnDate");
        Date dateOfReturn = dt.parse(expectedReturnDate);
        
        StaffMember staff = sfl.find(staffId);
        Asset asset = afl.find(assetId);
        
        AssetIssue issue = new AssetIssue();
        issue.setAsset(asset);
        issue.setStaffMember(staff);
        issue.setIssueDate(dateOfIssue);
        issue.setExpectedReturnDate(dateOfReturn);
        
        aifl.create(issue);
        
        asset.setStatus("Issued");
        afl.edit(asset);
        
        //Create Audit Logs
        AssetAuditLog log = new AssetAuditLog();
        log.setAsset(asset);
        log.setStaffMember(staff);
        log.setAction("ISSUED");
        log.setActionDate(new Date());
        log.setDescription("Asset issued to staff");

        auditFacade.create(log);
        
        request.setAttribute("staff", staff);
        request.setAttribute("asset", asset);
        request.setAttribute("dateOfIssue", dateOfIssue);
        request.setAttribute("dateOfReturn", dateOfReturn);
        
        RequestDispatcher disp = request.getRequestDispatcher("issue_asset_outcome.jsp");
        disp.forward(request, response);
    } catch (ParseException ex) {
        Logger.getLogger(IssueAssetServlet.class.getName()).log(Level.SEVERE, null, ex);
    }
    
}


}
