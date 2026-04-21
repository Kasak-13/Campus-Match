/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.PreparedStatement;
import com.mysql.jdbc.ResultSet;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import dao.SkillsDAO;
import db.DBConnector;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;



/**
 *
 * @author Lenovo
 */

public class AddSkillServlet extends HttpServlet {


    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userId") == null){
    response.sendRedirect("login.jsp");
    return;
}
        int userId = (int) session.getAttribute("userId");
        
        String skillName = request.getParameter("skillName");
        String skillType = request.getParameter("skillType");
        
        try{
            Connection con = (Connection) DBConnector.getConnection();
            String[] allowedSkills = { "Java","Python","Full Stack","UI/UX",
                "Machine Learning","Data Science","Android Development"
                
            };
            
            boolean valid = false;
            for(String s: allowedSkills){
                if(s.equalsIgnoreCase(skillName)){
                    valid=true;
                    break;
                }
            }
            
            if(!valid){
                response.sendRedirect("editProfile.jsp?error=invalidSkill");
                return;
            }
            
            PreparedStatement checkSame = (PreparedStatement) con.prepareStatement("SELECT * FROM SKILLS WHERE user_id=? and skill_name=? and skill_type=?");
            checkSame.setInt(1, userId);
            checkSame.setString(2, skillName);
            checkSame.setString(3, skillType);
            
            ResultSet rs1 = (ResultSet) checkSame.executeQuery();
            if(rs1.next()){
                response.sendRedirect("editProfile.jsp?error=alreadyExists");
                return;
            }
             PreparedStatement checkOther = (PreparedStatement) con.prepareStatement("SELECT * FROM SKILLS WHERE user_id=? and skill_name=? and skill_type<>?");
            checkOther.setInt(1, userId);
             checkOther.setString(2, skillName);
             checkOther.setString(3, skillType);
            
            ResultSet rs2 = (ResultSet) checkOther.executeQuery();
            if(rs2.next()){
                response.sendRedirect("editProfile.jsp?error=duplicateSkill");
                return;
            }
            SkillsDAO.addSkill(userId,skillName,skillType);
            
        } catch (SQLException ex) {
            Logger.getLogger(AddSkillServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        response.sendRedirect("editProfile.jsp");
    }

    

}
