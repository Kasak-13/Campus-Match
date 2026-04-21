package controller;

import dto.UserDTO;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import model.GoogleAuthenticator;

@WebServlet("/Google_Login")
public class Google_Login extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession oldSession = request.getSession(false);
if(oldSession != null){
    oldSession.invalidate(); // 🔥 clear old user
}HttpSession session = request.getSession(true);

        String email = request.getParameter("email");

//        HttpSession session = request.getSession(true);

        // 🔥 TEMP: hardcode for testing
       GoogleAuthenticator auth = new GoogleAuthenticator();
UserDTO user = auth.loginWithGoogle(email);

session.setAttribute("userId", user.getUserId());
session.setAttribute("email", user.getEmail());
session.setAttribute("name", user.getName());

        response.sendRedirect("dashboard.jsp");
    }
}