/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dto.UserDTO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.LoginAuthenticator;

import javax.servlet.annotation.WebServlet;

@WebServlet("/LoginChecker")
public class LoginChecker extends HttpServlet {

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
       String password = request.getParameter("password");
//       String name = request.getParameter("name");
if(!email.endsWith("@medicaps.ac.in")){
    response.sendRedirect("login.jsp?error=domain");
    return;
}
       
       UserDTO user = new UserDTO();
       user.setEmail(email);
       user.setPassword(password);
//       user.setName(name);
       LoginAuthenticator authenticator = new LoginAuthenticator();
       UserDTO loggedUser = authenticator.isLogin(user);
       if(loggedUser!=null)
       {
           HttpSession session = request.getSession(true);
          session.setAttribute("userId", loggedUser.getUserId());
           session.setAttribute("email", loggedUser.getEmail());
           session.setAttribute("name", loggedUser.getName());
           
           response.sendRedirect("dashboard.jsp");
       }
       
       else
       {
           response.sendRedirect("login.jsp");
       }
    }

   
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
       response.sendRedirect("login.jsp");
    }

    

}
