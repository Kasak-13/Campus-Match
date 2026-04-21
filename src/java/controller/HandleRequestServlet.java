/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.ConnectionDAO;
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
public class HandleRequestServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userId")==null){
            response.sendRedirect("login.jsp");
            return;
        }
        
        int currentUser = (int) session.getAttribute("userId");
        int senderId = Integer.parseInt(request.getParameter("senderId"));
        String action = request.getParameter("action");
        
        boolean status = false;
        if("accept".equals(action)){
            status = ConnectionDAO.acceptRequest(senderId,currentUser);
            response.sendRedirect("matchSuccess.jsp?userId="+senderId);
            return;
            
        } 
        else if("reject".equals(action)){
            status = ConnectionDAO.rejectRequest(senderId, currentUser);
        }
        
        response.sendRedirect("requests.jsp");
    }

    
}
