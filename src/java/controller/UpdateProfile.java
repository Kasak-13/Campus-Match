/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dto.ProfileDTO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UpdateProfileAuthenticator;

/**
 *
 * @author Lenovo
 */
public class UpdateProfile extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userId")==null){
            response.sendRedirect("login.jsp");
            return;
        }
        int userId = (int) session.getAttribute("userId");
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String enrollment = request.getParameter("enrollment_no");
        String department = request.getParameter("department");
        String branch = request.getParameter("branch");
        String year = request.getParameter("year");
        String gender = request.getParameter("gender");
//        String email = request.getParameter("email");

ProfileDTO user = new ProfileDTO();
user.setUserId(userId);
user.setName(name);
user.setEmail(email);
user.setEnrollment_no(enrollment);
user.setDepartment(department);
user.setBranch(branch);
user.setYear(year);
user.setGender(gender);
        UpdateProfileAuthenticator auth = new UpdateProfileAuthenticator();
        boolean updated = auth.updateProfile(user);
        if(updated){
            response.sendRedirect("editProfile.jsp");
        }
        else{
            response.sendRedirect("login.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
    }

}
