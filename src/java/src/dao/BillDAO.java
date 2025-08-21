/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package src.dao;

import src.dao.DBConnection;
import src.model.Bill;
import src.model.BillItem;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.*;
import java.time.*;

import java.util.List;
import java.util.ArrayList;
/**
 *
 * @author hamoo
 */
public class BillDAO {

    public int createBill(Bill bill) {
        String sql = "INSERT INTO bills (customer_id, bill_date, total_amount, discount, tax_rate, payment_status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, bill.getCustomerId());
            stmt.setDate(2, Date.valueOf(bill.getBillDate()));
            stmt.setDouble(3, bill.getTotalAmount());
            stmt.setDouble(4, bill.getDiscount());
            stmt.setDouble(5, bill.getTaxRate());
            stmt.setString(6, bill.getPaymentStatus());

            int affectedRows = stmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public boolean addBillItem(int billId, int itemId, int quantity, double unitPrice) {
        String sql = "INSERT INTO bill_items (bill_id, item_id, quantity, unit_price) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, billId);
            stmt.setInt(2, itemId);
            stmt.setInt(3, quantity);
            stmt.setDouble(4, unitPrice);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Bill getBillById(int id) {
        String sql = "SELECT b.*, c.name as customer_name FROM bills b JOIN customers c ON b.customer_id = c.account_number WHERE b.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return extractBillFromResultSet(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Bill> getAllBills() {
        List<Bill> bills = new ArrayList<>();
        String sql = "SELECT b.*, c.name as customer_name FROM bills b JOIN customers c ON b.customer_id = c.account_number ORDER BY b.bill_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                bills.add(extractBillFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bills;
    }

    public List<BillItem> getBillItems(int billId) {
        List<BillItem> billItems = new ArrayList<>();
        String sql = "SELECT bi.*, i.name as item_name, i.sku FROM bill_items bi JOIN items i ON bi.item_id = i.id WHERE bi.bill_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, billId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    BillItem billItem = new BillItem();
                    billItem.setBillId(rs.getInt("bill_id"));
                    billItem.setItemId(rs.getInt("item_id"));
                    billItem.setQuantity(rs.getInt("quantity"));
                    billItem.setUnitPrice(rs.getDouble("unit_price"));
                    billItem.setSubtotal(rs.getDouble("subtotal"));
                    billItem.setItemName(rs.getString("item_name"));
                    billItem.setSku(rs.getString("sku"));
                    billItems.add(billItem);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return billItems;
    }

    public boolean updatePaymentStatus(int billId, String status) {
        String sql = "UPDATE bills SET payment_status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, billId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    // Add these methods to your BillDAO class
    public double getTodaySales() {
        String sql = "SELECT SUM(final_amount) FROM bills WHERE DATE(bill_date) = CURDATE()";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public int getTodayBillsCount() {
        String sql = "SELECT COUNT(*) FROM bills WHERE DATE(bill_date) = CURDATE()";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getPendingBillsCount() {
        String sql = "SELECT COUNT(*) FROM bills WHERE payment_status = 'PENDING'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double getPendingAmount() {
        String sql = "SELECT SUM(final_amount) FROM bills WHERE payment_status = 'PENDING'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public List<Bill> getRecentBills(int limit) {
        List<Bill> bills = new ArrayList<>();
        String sql = "SELECT b.id, b.bill_date, b.final_amount, b.payment_status, c.name AS customer_name " +
                "FROM bills b JOIN customers c ON b.customer_id = c.account_number " +
                "ORDER BY b.bill_date DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, limit);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Bill bill = new Bill();
                    bill.setId(rs.getInt("id"));
                    bill.setBillDate(rs.getDate("bill_date").toLocalDate());
                    bill.setFinalAmount(rs.getDouble("final_amount"));
                    bill.setPaymentStatus(rs.getString("payment_status"));
                    bill.setCustomerName(rs.getString("customer_name"));
                    bills.add(bill);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bills;
    }

    public double getTotalSales(LocalDate startDate, LocalDate endDate) {
        String sql = "SELECT COALESCE(SUM(final_amount), 0) FROM bills WHERE bill_date BETWEEN ? AND ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, Date.valueOf(startDate));
            stmt.setDate(2, Date.valueOf(endDate));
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

    public double getAverageSale(LocalDate startDate, LocalDate endDate) {
        String sql = "SELECT COALESCE(AVG(final_amount), 0) FROM bills WHERE bill_date BETWEEN ? AND ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDate(1, Date.valueOf(startDate));
            stmt.setDate(2, Date.valueOf(endDate));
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

    private Bill extractBillFromResultSet(ResultSet rs) throws SQLException {
        Bill bill = new Bill();
        bill.setId(rs.getInt("id"));
        bill.setCustomerId(rs.getString("customer_id"));
        bill.setCustomerName(rs.getString("customer_name"));

        Date billDate = rs.getDate("bill_date");
        if (billDate != null) {
            bill.setBillDate(billDate.toLocalDate());
        }

        bill.setTotalAmount(rs.getDouble("total_amount"));
        bill.setDiscount(rs.getDouble("discount"));
        bill.setTaxRate(rs.getDouble("tax_rate"));
        bill.setFinalAmount(rs.getDouble("final_amount"));
        bill.setPaymentStatus(rs.getString("payment_status"));

        Timestamp createdAt = rs.getTimestamp("created_at");
        if (createdAt != null) {
            bill.setCreatedAt(createdAt.toLocalDateTime());
        }

        return bill;
    }


}
