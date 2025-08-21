// SalesReport.java
package src.model;

import java.util.List;
import java.time.LocalDate;

public class SalesReport {
    private double totalSales;
    private double averageOrderValue;
    private int totalItemsSold;
    private int totalCustomers;
    private List<DailySummary> dailySummaries;
    private List<Invoice> invoices;

    // Getters and setters
    public double getTotalSales() { return totalSales; }
    public void setTotalSales(double totalSales) { this.totalSales = totalSales; }

    public double getAverageOrderValue() { return averageOrderValue; }
    public void setAverageOrderValue(double averageOrderValue) { this.averageOrderValue = averageOrderValue; }

    public int getTotalItemsSold() { return totalItemsSold; }
    public void setTotalItemsSold(int totalItemsSold) { this.totalItemsSold = totalItemsSold; }

    public int getTotalCustomers() { return totalCustomers; }
    public void setTotalCustomers(int totalCustomers) { this.totalCustomers = totalCustomers; }

    public List<DailySummary> getDailySummaries() { return dailySummaries; }
    public void setDailySummaries(List<DailySummary> dailySummaries) { this.dailySummaries = dailySummaries; }

    public List<Invoice> getInvoices() { return invoices; }
    public void setInvoices(List<Invoice> invoices) { this.invoices = invoices; }
}