/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.pahana.registrsation;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
/**
 *
 * @author hamoo
 */
@WebServlet(name = "register", urlPatterns = {"/register"})
public class registrationServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
//    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        response.setContentType("text/html;charset=UTF-8");
//        try (PrintWriter out = response.getWriter()) {
//            /* TODO output your page here. You may use following sample code. */
//            out.println("<!DOCTYPE html>");
//            out.println("<html>");
//            out.println("<head>");
//            out.println("<title>Servlet registrationServlet</title>");
//            out.println("</head>");
//            out.println("<body>");
//            out.println("<h1>Servlet registrationServlet at " + request.getContextPath() + "</h1>");
//            out.println("</body>");
//            out.println("</html>");
//        }
//    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
//        processRequest(request, response);
       
       
       
    String uName = request.getParameter("name");
    String uEmail = request.getParameter("email");
    String uPassword = request.getParameter("pass");
    String uRePassword = request.getParameter("re_pass");
    String uContact = request.getParameter("contact");
    String uAgreeTerm = request.getParameter("agree-term");

    // Optional: Check if checkbox was ticked
    boolean isAgreed = (uAgreeTerm != null);
    
//    PrintWriter out = response.getWriter();
//        out.print(uName  + "\n");
//        out.print(uEmail + "\n");
//        out.print(uPassword + "\n");
//        out.print(uRePassword + "\n");
//        
//        out.print(uContact + "\n");
//        out.print(isAgreed + "\n");

Connection conn = null;
PreparedStatement pst = null;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahana_edu", "root", "");
            pst = conn.prepareStatement("INSERT INTO users (username, password, email, account, address, phone) values(?,?,?,?,?,?)");
            RequestDispatcher dispatcher = null;
            
            pst.setString(1, uName);
            pst.setString(2, uPassword); // Consider hashing this!
            pst.setString(3, uEmail);
            pst.setString(4, isAgreed ? "1" : "0"); // Example value for 'account'
            pst.setString(5, "00"); // No address field from form, leave blank
            pst.setString(6, uContact);

            // Execute insert
            int rowCount = pst.executeUpdate();
            dispatcher = request.getRequestDispatcher("registration.jsp");
            if (rowCount > 0) {
//                out.print("✅ User registered successfully!");
                request.setAttribute("status", "success");
            } else {
                request.setAttribute("status","failed");
            }

            // Clean up
            pst.close();
            conn.close();

            dispatcher.forward(request, response);
            

        } catch (Exception e) {
           
            e.printStackTrace();
//            out.print("errrorrr : " + e.toString());
        } finally {

            try {
                if (pst != null) pst.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
            

    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override   
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>
    
    
    

}
