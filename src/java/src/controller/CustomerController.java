/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package src.controller;

/**
 *
 * @author hamoo
 */
import src.model.Customer;
import src.service.CustomerService;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/customers")
public class CustomerController extends HttpServlet {
    private CustomerService customerService = new CustomerService();

//    @Override
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        List<Customer> customers = customerService.getAllCustomers();
//
//        System.out.println("comessss herererererere  " + customers.size());
//        request.setAttribute("customers", customers);
//        request.getRequestDispatcher("/views/customer/list.jsp").forward(request, response);
//    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("edit".equals(action)) {
            String accountNumber = request.getParameter("account");
            if (accountNumber != null) {
                Customer customer = customerService.getCustomer(accountNumber);
                if (customer != null) {
                    request.setAttribute("customer", customer);
                    request.getRequestDispatcher("/views/customer/edit.jsp").forward(request, response);
                } else {
                    request.setAttribute("error", "Customer not found");
                    request.getRequestDispatcher("/views/customer/list.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("error", "Invalid account number");
                request.getRequestDispatcher("/views/customer/list.jsp").forward(request, response);
            }
        } else {
            List<Customer> customers = customerService.getAllCustomers();
            System.out.println("comessss herererererere  " + customers.size());
            request.setAttribute("customers", customers);
            request.getRequestDispatcher("/views/customer/list.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
                
        if ("add".equals(action)) {
            Customer customer = new Customer(
                request.getParameter("accountNumber"),
                request.getParameter("name"),
                request.getParameter("address"),
                request.getParameter("telephone"),
                request.getParameter("email")
            );
        
            if (customerService.addCustomer(customer)) {
                        
                response.sendRedirect(request.getContextPath() + "/customers?success=Customer added");
            } else {
        
                request.setAttribute("error", "Failed to add customer");
                request.getRequestDispatcher("/views/customer/add.jsp").forward(request, response);
            }
                    
        }
        else if ("update".equals(action)) {
                    
            Customer customer = new Customer(
                request.getParameter("accountNumber"),
                request.getParameter("name"),
                request.getParameter("address"),
                request.getParameter("telephone"),
                request.getParameter("email")
            );
            
            if (customerService.updateCustomer(customer)) {
        
                response.sendRedirect(request.getContextPath() + "/customers?success=Customer updated");
            } else {
                        
                request.setAttribute("error", "Failed to update customer");
                request.getRequestDispatcher("/WEB-INF/views/customer/edit.jsp").forward(request, response);
            }
        
        }
    }
}
