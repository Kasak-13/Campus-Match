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
import java.net.URLDecoder;
/**
 *
 * @author Lenovo
 */
public class DeleteSkillServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if(session==null || session.getAttribute("userId")==null){
            response.sendRedirect("login.jsp");
            return;
        }
        int userId = (int) session.getAttribute("userId");
        String skill = request.getParameter("skill");
        String type = request.getParameter("type");
        skill = URLDecoder.decode(skill, "UTF-8");
        try{
            Connection con = (Connection) DBConnector.getConnection();
            
            PreparedStatement ps = (PreparedStatement) con.prepareStatement(
            "delete from skills where user_id=? and skill_name=? and skill_type=?"
            );
            ps.setInt(1, userId);
            ps.setString(2, skill);
            ps.setString(3, type);
            
            ps.executeUpdate();
            
        }
        
        catch(Exception e){
            e.printStackTrace();
        }
        response.sendRedirect("editProfile.jsp");
        
        
    }


}
