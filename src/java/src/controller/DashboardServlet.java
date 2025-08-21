package src.controller;

import src.dao.BillDAO;
import src.dao.CustomerDAO;
import src.dao.ItemDAO;
import src.model.Bill;
import src.model.Item;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        BillDAO billDAO = new BillDAO();
        CustomerDAO customerDAO = new CustomerDAO();
        ItemDAO itemDAO = new ItemDAO();
        
        // Get dashboard statistics
        double todaySales = billDAO.getTodaySales();
        int todayBillsCount = billDAO.getTodayBillsCount();
        int pendingBillsCount = billDAO.getPendingBillsCount();
        double pendingAmount = billDAO.getPendingAmount();
        int lowStockCount = itemDAO.getLowStockCount();
//        int customerCount = customerDAO.getCustomerCount();
        
        // Get recent bills
        List<Bill> recentBills = billDAO.getRecentBills(5);
        
        // Get low stock items
        List<Item> lowStockItems = itemDAO.getLowStockItems();
        
        // Set attributes for JSP
        request.setAttribute("todaySales", String.format("%.2f", todaySales));
        request.setAttribute("todayBillsCount", todayBillsCount);
        request.setAttribute("pendingBillsCount", pendingBillsCount);
        request.setAttribute("pendingAmount", String.format("%.2f", pendingAmount));
        request.setAttribute("lowStockCount", lowStockCount);
//        request.setAttribute("customerCount", customerCount);
        request.setAttribute("recentBills", recentBills);
        request.setAttribute("lowStockItems", lowStockItems);
        
        request.getRequestDispatcher("views/home.jsp").forward(request, response);
    }
}