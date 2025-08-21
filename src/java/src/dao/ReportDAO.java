package src.dao;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ReportDAO {
    public Map<String, Double> getDailySalesTrend(LocalDate startDate, LocalDate endDate) {
        Map<String, Double> salesTrend = new HashMap<>();
        String sql = "SELECT DATE(bill_date) as sale_date, SUM(final_amount) as daily_sales " +
                "FROM bills WHERE bill_date BETWEEN ? AND ? " +
                "GROUP BY DATE(bill_date) ORDER BY sale_date";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, Date.valueOf(startDate));
            stmt.setDate(2, Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    salesTrend.put(rs.getString("sale_date"), rs.getDouble("daily_sales"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return salesTrend;
    }

    public List<Map<String, Object>> getTopSellingItems(LocalDate startDate, LocalDate endDate, int limit) {
        List<Map<String, Object>> topItems = new ArrayList<>();
        String sql = "SELECT i.name, i.sku, SUM(bi.quantity) as total_quantity, SUM(bi.subtotal) as total_sales " +
                "FROM bill_items bi " +
                "JOIN bills b ON bi.bill_id = b.id " +
                "JOIN items i ON bi.item_id = i.id " +
                "WHERE b.bill_date BETWEEN ? AND ? " +
                "GROUP BY i.id, i.name, i.sku " +
                "ORDER BY total_quantity DESC " +
                "LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, Date.valueOf(startDate));
            stmt.setDate(2, Date.valueOf(endDate));
            stmt.setInt(3, limit);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> item = new HashMap<>();
                    item.put("name", rs.getString("name"));
                    item.put("sku", rs.getString("sku"));
                    item.put("quantity", rs.getInt("total_quantity"));
                    item.put("sales", rs.getDouble("total_sales"));
                    topItems.add(item);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return topItems;
    }

    public List<Map<String, Object>> getCustomerSales(LocalDate startDate, LocalDate endDate) {
        List<Map<String, Object>> customerSales = new ArrayList<>();
        String sql = "SELECT c.account_number, c.name, COUNT(b.id) as order_count, SUM(b.final_amount) as total_spent " +
                "FROM customers c " +
                "LEFT JOIN bills b ON c.account_number = b.customer_id AND b.bill_date BETWEEN ? AND ? " +
                "GROUP BY c.account_number, c.name " +
                "ORDER BY total_spent DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, Date.valueOf(startDate));
            stmt.setDate(2, Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> customer = new HashMap<>();
                    customer.put("accountNumber", rs.getString("account_number"));
                    customer.put("name", rs.getString("name"));
                    customer.put("orderCount", rs.getInt("order_count"));
                    customer.put("totalSpent", rs.getDouble("total_spent"));
                    customerSales.add(customer);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return customerSales;
    }

    public Map<String, Integer> getCategoryDistribution() {
        Map<String, Integer> categoryDistribution = new HashMap<>();
        String sql = "SELECT category, COUNT(*) as item_count FROM items GROUP BY category";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                categoryDistribution.put(rs.getString("category"), rs.getInt("item_count"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return categoryDistribution;
    }

    public List<Map<String, Object>> getInventoryStatusReport() {
        List<Map<String, Object>> inventoryStatus = new ArrayList<>();
        String sql = "SELECT name, sku, stock, min_stock, price, " +
                "CASE WHEN stock = 0 THEN 'Out of Stock' " +
                "     WHEN stock <= min_stock THEN 'Low Stock' " +
                "     ELSE 'In Stock' END as status " +
                "FROM items ORDER BY status, name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", rs.getString("name"));
                item.put("sku", rs.getString("sku"));
                item.put("stock", rs.getInt("stock"));
                item.put("minStock", rs.getInt("min_stock"));
                item.put("price", rs.getDouble("price"));
                item.put("status", rs.getString("status"));
                inventoryStatus.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return inventoryStatus;
    }

    public Map<String, Object> getSalesSummaryReport(LocalDate startDate, LocalDate endDate) {
        Map<String, Object> summary = new HashMap<>();
        String sql = "SELECT " +
                "COUNT(*) as total_orders, " +
                "SUM(final_amount) as total_sales, " +
                "AVG(final_amount) as average_order, " +
                "MIN(final_amount) as smallest_order, " +
                "MAX(final_amount) as largest_order, " +
                "SUM(CASE WHEN payment_status = 'PENDING' THEN final_amount ELSE 0 END) as pending_amount, " +
                "SUM(CASE WHEN payment_status = 'PAID' THEN final_amount ELSE 0 END) as paid_amount " +
                "FROM bills WHERE bill_date BETWEEN ? AND ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, Date.valueOf(startDate));
            stmt.setDate(2, Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    summary.put("totalOrders", rs.getInt("total_orders"));
                    summary.put("totalSales", rs.getDouble("total_sales"));
                    summary.put("averageOrder", rs.getDouble("average_order"));
                    summary.put("smallestOrder", rs.getDouble("smallest_order"));
                    summary.put("largestOrder", rs.getDouble("largest_order"));
                    summary.put("pendingAmount", rs.getDouble("pending_amount"));
                    summary.put("paidAmount", rs.getDouble("paid_amount"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return summary;
    }
}