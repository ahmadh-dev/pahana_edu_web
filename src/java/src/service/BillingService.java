/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package src.service;

/**
 *
 * @author hamoo
 */
import src.dao.BillDAO;
import src.dao.ItemDAO;
import src.model.Bill;
import src.model.BillItem;
import src.model.Item;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

public class BillingService {
    private BillDAO billDAO = new BillDAO();
    private ItemDAO itemDAO = new ItemDAO();

    public Bill createBill(String customerId, List<BillItem> items, double discount, double taxRate) {
        // Calculate bill amounts
        BigDecimal subtotal = BigDecimal.ZERO;
        for (BillItem item : items) {
            Item itemDetails = itemDAO.getItemById(item.getItemId());
            BigDecimal itemPrice = BigDecimal.valueOf(itemDetails.getPrice());
            BigDecimal itemQuantity = BigDecimal.valueOf(item.getQuantity());
            BigDecimal itemSubtotal = itemPrice.multiply(itemQuantity);
            subtotal = subtotal.add(itemSubtotal);
        }

        BigDecimal discountAmount = subtotal.multiply(BigDecimal.valueOf(discount / 100));
        BigDecimal taxableAmount = subtotal.subtract(discountAmount);
        BigDecimal taxAmount = taxableAmount.multiply(BigDecimal.valueOf(taxRate / 100));
        BigDecimal total = taxableAmount.add(taxAmount);

        // Create bill
        Bill bill = new Bill();
        bill.setCustomerId(customerId);
        bill.setBillDate(LocalDate.now());
        bill.setTotalAmount(subtotal.doubleValue());
        bill.setDiscount(discount);
        bill.setTaxRate(taxRate);
        bill.setFinalAmount(total.doubleValue());

        // Save to database
        int billId = billDAO.createBill(bill);
        if (billId > 0) {
            bill.setId(billId);
            return bill;
        }
        return null;
    }



    public Bill getBill(int billId) {
        return billDAO.getBillById(billId);
    }

    public List<BillItem> getBillItems(int billId) {
        List<BillItem> billItems = billDAO.getBillItems(billId);
        // If subtotal is not stored in DB, calculate it (fallback)
        for (BillItem item : billItems) {
            if (item.getSubtotal() == 0) {
                item.setSubtotal(item.getUnitPrice() * item.getQuantity());
            }
        }
        return billItems;
    }

    public List<Bill> getAllBills() {
        return billDAO.getAllBills();
    }

    public boolean updatePaymentStatus(int billId, String status) {
        return billDAO.updatePaymentStatus(billId, status);
    }

    // Dashboard-related methods
    public double getTodaySales() {
        return billDAO.getTodaySales();
    }

    public int getTodayBillsCount() {
        return billDAO.getTodayBillsCount();
    }

    public int getPendingBillsCount() {
        return billDAO.getPendingBillsCount();
    }

    public double getPendingAmount() {
        return billDAO.getPendingAmount();
    }

    public List<Bill> getRecentBills(int limit) {
        return billDAO.getRecentBills(limit);
    }

    public double getTotalSales(LocalDate startDate, LocalDate endDate) {
        return billDAO.getTotalSales(startDate, endDate);
    }

    public double getAverageSale(LocalDate startDate, LocalDate endDate) {
        return billDAO.getAverageSale(startDate, endDate);
    }
}