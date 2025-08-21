package src.controller;

import src.service.ReportService;
import java.io.IOException;
import java.time.LocalDate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/reports")
public class ReportController extends HttpServlet {

    private final ReportService reportService = new ReportService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String reportType = request.getParameter("type");

        if ("sales".equals(reportType)) {
            request.setAttribute("salesReport", reportService.generateSalesReport());
            request.getRequestDispatcher("views/report/sales.jsp").forward(request, response);
        }
        else if ("inventory".equals(reportType)) {
            request.setAttribute("inventoryReport", reportService.generateInventoryReport());
            request.getRequestDispatcher("views/report/inventory.jsp").forward(request, response);
        }
        else {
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
            request.setAttribute("salesReport", reportService.generateSalesReport(startDate, endDate));
            request.setAttribute("startDate", startDate);
            request.setAttribute("endDate", endDate);
            request.getRequestDispatcher("views/report/sales.jsp").forward(request, response);
        }
        else if ("inventory".equals(reportType)) {
            request.setAttribute("inventoryReport", reportService.generateInventoryReport());
            request.getRequestDispatcher("views/report/inventory.jsp").forward(request, response);
        }
    }
}