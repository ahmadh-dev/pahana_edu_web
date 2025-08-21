package src.dao;

import src.model.SalesReport;
import src.model.DailySummary;
import src.model.Invoice;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class SalesDAO {

    public SalesReport generateSalesReport(LocalDate startDate, LocalDate endDate) {
        SalesReport report = new SalesReport();

        // Calculate summary statistics
        report.setTotalSales(getTotalSales(startDate, endDate));
        report.setAverageOrderValue(getAverageOrderValue(startDate, endDate));
        report.setTotalItemsSold(getTotalItemsSold(startDate, endDate));
        report.setTotalCustomers(getTotalCustomers(startDate, endDate));

        // Get daily summaries
        report.setDailySummaries(getDailySummaries(startDate, endDate));

        // Get invoice details
        report.setInvoices(getInvoices(startDate, endDate));

        return report;
    }

    private double getTotalSales(LocalDate startDate, LocalDate endDate) {
        String sql = "SELECT SUM(final_amount) FROM bills WHERE bill_date BETWEEN ? AND ? AND payment_status = 'PAID'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, java.sql.Date.valueOf(startDate));
            stmt.setDate(2, java.sql.Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    private double getAverageOrderValue(LocalDate startDate, LocalDate endDate) {
        String sql = "SELECT AVG(final_amount) FROM bills WHERE bill_date BETWEEN ? AND ? AND payment_status = 'PAID'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, java.sql.Date.valueOf(startDate));
            stmt.setDate(2, java.sql.Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    private int getTotalItemsSold(LocalDate startDate, LocalDate endDate) {
        String sql = "SELECT SUM(quantity) FROM bill_items bi " +
                "JOIN bills b ON bi.bill_id = b.id " +
                "WHERE b.bill_date BETWEEN ? AND ? AND b.payment_status = 'PAID'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, java.sql.Date.valueOf(startDate));
            stmt.setDate(2, java.sql.Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private int getTotalCustomers(LocalDate startDate, LocalDate endDate) {
        String sql = "SELECT COUNT(DISTINCT customer_id) FROM bills WHERE bill_date BETWEEN ? AND ? AND payment_status = 'PAID'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, java.sql.Date.valueOf(startDate));
            stmt.setDate(2, java.sql.Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private List<DailySummary> getDailySummaries(LocalDate startDate, LocalDate endDate) {
        List<DailySummary> summaries = new ArrayList<>();
        String sql = "SELECT DATE(bill_date) as sale_date, " +
                "COUNT(*) as order_count, " +
                "SUM(bi.quantity) as items_sold, " +
                "SUM(b.final_amount) as total_sales, " +
                "AVG(b.final_amount) as avg_order " +
                "FROM bills b " +
                "JOIN bill_items bi ON b.id = bi.bill_id " +
                "WHERE b.bill_date BETWEEN ? AND ? AND b.payment_status = 'PAID' " +
                "GROUP BY DATE(bill_date) " +
                "ORDER BY sale_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, java.sql.Date.valueOf(startDate));
            stmt.setDate(2, java.sql.Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    DailySummary summary = new DailySummary();
                    summary.setDate(rs.getDate("sale_date").toLocalDate());
                    summary.setOrderCount(rs.getInt("order_count"));
                    summary.setItemsSold(rs.getInt("items_sold"));
                    summary.setTotalSales(rs.getDouble("total_sales"));
                    summary.setAverageOrder(rs.getDouble("avg_order"));
                    summaries.add(summary);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return summaries;
    }

    private List<Invoice> getInvoices(LocalDate startDate, LocalDate endDate) {
        List<Invoice> invoices = new ArrayList<>();
        String sql = "SELECT b.id, b.bill_number, b.bill_date, " +
                "COALESCE(c.name, b.customer_id) as customer_name, " +
                "(SELECT COUNT(*) FROM bill_items WHERE bill_id = b.id) as item_count, " +
                "b.final_amount, b.payment_status " +
                "FROM bills b " +
                "LEFT JOIN customers c ON b.customer_id = c.account_number " +
                "WHERE b.bill_date BETWEEN ? AND ? " +
                "ORDER BY b.bill_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, java.sql.Date.valueOf(startDate));
            stmt.setDate(2, java.sql.Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Invoice invoice = new Invoice();
                    invoice.setId(rs.getInt("id"));
                    invoice.setInvoiceNumber(rs.getString("bill_number"));
                    invoice.setDate(rs.getDate("bill_date").toLocalDate());
                    invoice.setCustomerName(rs.getString("customer_name"));
                    invoice.setItemCount(rs.getInt("item_count"));
                    invoice.setAmount(rs.getDouble("final_amount"));
                    invoice.setStatus(rs.getString("payment_status"));
                    invoices.add(invoice);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return invoices;
    }
}