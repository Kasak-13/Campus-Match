/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.PreparedStatement;
import com.mysql.jdbc.ResultSet;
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
public class UpdatePasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
         HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userId") == null){
            response.sendRedirect("login.jsp");
            return;
        }
         int userId = (int) session.getAttribute("userId");

        String current = request.getParameter("current");
        String newPass = request.getParameter("new");
        String confirm = request.getParameter("confirm");
        String pattern = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@#$%^&+=!]).{8,}$";
        
         try {
            Connection con = (Connection) DBConnector.getConnection();

           
            PreparedStatement ps = (PreparedStatement) con.prepareStatement(
                "SELECT password FROM users WHERE id=?"
            );
            ps.setInt(1, userId);

            ResultSet rs = (ResultSet) ps.executeQuery();

            if(rs.next()){
                String dbPass = rs.getString("password");

                if(!dbPass.equals(current)){
                    response.sendRedirect("editProfile.jsp?error=wrongCurrent");
                    return;
                }

                
                if(!newPass.matches(pattern)){
                    response.sendRedirect("editProfile.jsp?error=weakPassword");
                    return;
                }

                
                if(!newPass.equals(confirm)){
                    response.sendRedirect("editProfile.jsp?error=notMatch");
                    return;
                }

                
                PreparedStatement ps2 = (PreparedStatement) con.prepareStatement(
                    "UPDATE users SET password=? WHERE id=?"
                );
                ps2.setString(1, newPass);
                ps2.setInt(2, userId);
                ps2.executeUpdate();

                response.sendRedirect("editProfile.jsp?success=passwordUpdated");
            }

        } catch(Exception e){
            e.printStackTrace();
        }
    }

  
}
