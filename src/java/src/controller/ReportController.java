package src.controller;

import src.service.ReportService;
import src.dao.ItemDAO;
import src.model.Item;
import src.model.SalesReport;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.Set;
import java.util.HashSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/reports")
public class ReportController extends HttpServlet {

    private final ReportService reportService = new ReportService();
    private final ItemDAO itemDAO = new ItemDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String reportType = request.getParameter("type");

        if ("sales".equals(reportType)) {
            // Get date parameters if available
            String startDateStr = request.getParameter("startDate");
            String endDateStr = request.getParameter("endDate");

            LocalDate startDate = startDateStr != null && !startDateStr.isEmpty()
                    ? LocalDate.parse(startDateStr) : LocalDate.now().minusDays(30);
            LocalDate endDate = endDateStr != null && !endDateStr.isEmpty()
                    ? LocalDate.parse(endDateStr) : LocalDate.now();

            // Generate sales report
            SalesReport salesReport = reportService.generateSalesReport(startDate, endDate);

            // Set attributes for the JSP
            request.setAttribute("salesReport", salesReport);
            request.setAttribute("startDate", startDate);
            request.setAttribute("endDate", endDate);

            request.getRequestDispatcher("views/report/sales.jsp").forward(request, response);
        }
        else if ("inventory".equals(reportType)) {
            // Get all items
            List<Item> allItems = itemDAO.getAllItems();

            // Calculate summary statistics
            int totalItemsCount = allItems.size();
            double totalInventoryValue = itemDAO.getTotalInventoryValue();
            int lowStockCount = itemDAO.getLowStockCount();

            // Get unique categories count
            Set<String> categories = new HashSet<>();
            for (Item item : allItems) {
                categories.add(item.getCategory());
            }
            int categoriesCount = categories.size();

            // Set attributes for the JSP
            request.setAttribute("inventoryReport", allItems);
            request.setAttribute("totalItemsCount", totalItemsCount);
            request.setAttribute("totalInventoryValue", totalInventoryValue);
            request.setAttribute("lowStockCount", lowStockCount);
            request.setAttribute("categoriesCount", categoriesCount);

            request.getRequestDispatcher("views/report/inventory.jsp").forward(request, response);
        }
        // In your ReportController's doGet method
        else {
            // Get data for the dashboard
            double totalRevenue = reportService.getTotalRevenue();
            int totalItems = itemDAO.getAllItems().size();
            int lowStockItems = itemDAO.getLowStockCount();
            int totalCustomers = reportService.getTotalCustomers();
            int salesCount = reportService.getSalesCountThisMonth();
            double monthlyRevenue = reportService.getMonthlyRevenue();
            String inventoryValue = formatCurrency(itemDAO.getTotalInventoryValue());
            int lowStockCount = itemDAO.getLowStockCount();

            // Set attributes for the JSP
            request.setAttribute("totalRevenue", totalRevenue);
            request.setAttribute("totalItems", totalItems);
            request.setAttribute("lowStockItems", lowStockItems);
            request.setAttribute("totalCustomers", totalCustomers);
            request.setAttribute("salesCount", salesCount);
            request.setAttribute("monthlyRevenue", monthlyRevenue);
            request.setAttribute("inventoryValue", inventoryValue);
            request.setAttribute("lowStockCount", lowStockCount);

            request.getRequestDispatcher("views/report/index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String reportType = request.getParameter("reportType");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        LocalDate startDate = startDateStr != null && !startDateStr.isEmpty()
                ? LocalDate.parse(startDateStr) : LocalDate.now().minusDays(30);
        LocalDate endDate = endDateStr != null && !endDateStr.isEmpty()
                ? LocalDate.parse(endDateStr) : LocalDate.now();

        if ("sales".equals(reportType)) {
            // Generate sales report with date filters
            SalesReport salesReport = reportService.generateSalesReport(startDate, endDate);

            // Set attributes for the JSP
            request.setAttribute("salesReport", salesReport);
            request.setAttribute("startDate", startDate);
            request.setAttribute("endDate", endDate);

            request.getRequestDispatcher("views/report/sales.jsp").forward(request, response);
        }
        else if ("inventory".equals(reportType)) {
            // Get all items
            List<Item> allItems = itemDAO.getAllItems();

            // Calculate summary statistics
            int totalItemsCount = allItems.size();
            double totalInventoryValue = itemDAO.getTotalInventoryValue();
            int lowStockCount = itemDAO.getLowStockCount();

            // Get unique categories count
            Set<String> categories = new HashSet<>();
            for (Item item : allItems) {
                categories.add(item.getCategory());
            }
            int categoriesCount = categories.size();

            // Set attributes for the JSP
            request.setAttribute("inventoryReport", allItems);
            request.setAttribute("totalItemsCount", totalItemsCount);
            request.setAttribute("totalInventoryValue", totalInventoryValue);
            request.setAttribute("lowStockCount", lowStockCount);
            request.setAttribute("categoriesCount", categoriesCount);

            request.getRequestDispatcher("views/report/inventory.jsp").forward(request, response);
        }
    }
}