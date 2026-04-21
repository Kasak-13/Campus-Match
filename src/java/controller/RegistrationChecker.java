/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dto.RegistrationDTO;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.RegistrationAuthenticator;

/**
 *
 * @author Lenovo
 */
import javax.servlet.annotation.WebServlet;

@WebServlet("/RegistrationChecker")

public class RegistrationChecker extends HttpServlet {

    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String gender = request.getParameter("gender");
        String enrollment_no = request.getParameter("enrollment_no");
        String department = request.getParameter("department");
        String branch = request.getParameter("branch");
        String year = request.getParameter("year");
        
        if (!email.endsWith("@medicaps.ac.in")) {
    response.sendRedirect("register.jsp?error=domain");
    return;
}
        
        RegistrationDTO user1 = new RegistrationDTO();
        user1.setName(name);
        user1.setEmail(email);
        user1.setPassword(password);
        user1.setGender(gender);
        user1.setEnrollment_no(enrollment_no);
        user1.setDepartment(department);
        user1.setBranch(branch);
       user1.setYear(year);
        
        RegistrationAuthenticator authenticator = new RegistrationAuthenticator();
        boolean register = false;
        try {
            register = authenticator.isRegister(user1);
        } catch (SQLException ex) {
            Logger.getLogger(RegistrationChecker.class.getName()).log(Level.SEVERE, null, ex);
        }
        if(register){
            response.sendRedirect("login.jsp");
        }
        else{
       response.sendRedirect("register.jsp?error=failed");
        }
    }

   
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
       response.sendRedirect("register.jsp");
    
    }
}
