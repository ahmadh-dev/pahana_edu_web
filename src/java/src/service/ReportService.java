/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package src.service;

import src.dao.ReportDAO;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 *
 * @author hamoo
 */
public class ReportService {
    private final ReportDAO reportDAO = new ReportDAO();

    public Map<String, Object> generateSalesReport() {
        LocalDate endDate = LocalDate.now();
        LocalDate startDate = endDate.minusDays(30);
        return generateSalesReport(startDate, endDate);
    }

    public Map<String, Object> generateSalesReport(LocalDate startDate, LocalDate endDate) {
        Map<String, Object> report = new HashMap<>();
        report.put("summary", reportDAO.getSalesSummaryReport(startDate, endDate));
        report.put("dailyTrend", reportDAO.getDailySalesTrend(startDate, endDate));
        report.put("topItems", reportDAO.getTopSellingItems(startDate, endDate, 10)); // Top 10 items
        report.put("customerSales", reportDAO.getCustomerSales(startDate, endDate));
        return report;
    }

    public Map<String, Object> generateInventoryReport() {
        Map<String, Object> report = new HashMap<>();
        report.put("categoryDistribution", reportDAO.getCategoryDistribution());
        report.put("inventoryStatus", reportDAO.getInventoryStatusReport());
        return report;
    }
}