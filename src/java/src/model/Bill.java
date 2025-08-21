package src.model;

import java.time.LocalDate;
import java.time.LocalDateTime;

public class Bill {
    private int id;
    private String customerId;
    private LocalDate billDate;
    private double totalAmount;
    private double discount;
    private double taxRate;
    private double finalAmount;
    private String paymentStatus; // PENDING, PAID, PARTIAL
    private LocalDateTime createdAt;

    // Additional field for UI (not in database)
    private String customerName;

    // Constructors
    public Bill() {}

    public Bill(int id, String customerId, LocalDate billDate, double totalAmount,
                double discount, double taxRate, double finalAmount,
                String paymentStatus, LocalDateTime createdAt) {
        this.id = id;
        this.customerId = customerId;
        this.billDate = billDate;
        this.totalAmount = totalAmount;
        this.discount = discount;
        this.taxRate = taxRate;
        this.finalAmount = finalAmount;
        this.paymentStatus = paymentStatus;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCustomerId() { return customerId; }
    public void setCustomerId(String customerId) { this.customerId = customerId; }

    public LocalDate getBillDate() { return billDate; }
    public void setBillDate(LocalDate billDate) { this.billDate = billDate; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public double getDiscount() { return discount; }
    public void setDiscount(double discount) { this.discount = discount; }

    public double getTaxRate() { return taxRate; }
    public void setTaxRate(double taxRate) { this.taxRate = taxRate; }

    public double getFinalAmount() { return finalAmount; }
    public void setFinalAmount(double finalAmount) { this.finalAmount = finalAmount; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    // Helper method for UI
    public String getFormattedDate() {
        return billDate != null ? billDate.toString() : "";
    }
}