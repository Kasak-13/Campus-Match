/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.PreparedStatement;
import db.DBConnector;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Lenovo
 */
public class AddProjects extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
         HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("userId") == null){
            response.sendRedirect("login.jsp");
            return;
        }
        
        int userId = (int) session.getAttribute("userId");

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String github = request.getParameter("github");
        
        try {
            Connection con = (Connection) DBConnector.getConnection();

            // ✅ CORRECT COLUMN NAMES
            String query = "INSERT INTO projects (user_id, project_title, project_description, project_link) VALUES (?, ?, ?, ?)";

            PreparedStatement ps = (PreparedStatement) con.prepareStatement(query);

            ps.setInt(1, userId);
            ps.setString(2, title);
            ps.setString(3, description);
            ps.setString(4, github);

            ps.executeUpdate();
if(!github.startsWith("http")){
    response.sendRedirect("editProfile.jsp?error=invalidLink");
    return;
}
        } catch(Exception e){
            e.printStackTrace();
        }

        response.sendRedirect("editProfile.jsp");
    }
    }

    
