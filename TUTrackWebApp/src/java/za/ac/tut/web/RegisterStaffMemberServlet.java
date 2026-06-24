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
import za.ac.tut.ejb.bl.StaffMemberFacadeLocal;
import za.ac.tut.entities.StaffMember;

/**
 *
 * @author NKULULEKO
 */
public class RegisterStaffMemberServlet extends HttpServlet {

    
    @EJB
    private StaffMemberFacadeLocal sfl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long staffNumber  = Long.parseLong(request.getParameter("staffNumber"));
        String name = request.getParameter("name");
        String surname = request.getParameter("surname");
        String email = request.getParameter("email");
        String department = request.getParameter("department");
        
        StaffMember staff = new StaffMember();
        staff.setId(staffNumber);
        staff.setName(name);
        staff.setSurname(surname);
        staff.setEmail(email);
        staff.setDepartment(department);
        
        sfl.create(staff);
        
        request.setAttribute("staffNumber", staffNumber);
        request.setAttribute("name", name);
        request.setAttribute("surname", surname);
        request.setAttribute("email", email);
        request.setAttribute("department", department);
        
        RequestDispatcher disp = request.getRequestDispatcher("register_staff_member_outcome.jsp");
        disp.forward(request, response);
    }


}
