/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package src.controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import src.model.UserModel;
import src.service.LoginService;

/**
 *
 * @author hamoo
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {
    private LoginService loginService;
    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        loginService = new LoginService();

         String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();
        
        
        UserModel user = null;
        
        try {
            user = loginService.Login(email, password);
        } catch (Exception e) {
            
            System.out.println("Errorrrr : " + e.toString());
        }
//           UserModel user = loginService.Login(email, password);

          if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("userId", user.getId());
            session.setAttribute("username", user.getName());
            session.setAttribute("email", user.getEmail());
            session.setAttribute("role", user.getRole());

              System.out.println("userId : " + user.getId());
              System.out.println("username : " + user.getName());
              System.out.println("email : " + user.getEmail());
              System.out.println("role : " + user.getRole());




            switch (user.getRole().toLowerCase()) {
                case "customer": response.sendRedirect("UsersDashboard.jsp"); break;
                case "1": response.sendRedirect("dashboard.jsp"); break;
                case "driver": response.sendRedirect("DriverDashboard.jsp"); break;
                default: response.sendRedirect("login.jsp?error=Invalid Role");
            }
        } else {
            response.sendRedirect("login.jsp?error=Invalid Email or Password");
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
 
}
