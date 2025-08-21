package src.model;

import java.time.LocalDate;

public class DailySummary {
    private LocalDate date;
    private int orderCount;
    private int itemsSold;
    private double totalSales;
    private double averageOrder;

    // Getters and setters
    public LocalDate getDate() { return date; }
    public void setDate(LocalDate date) { this.date = date; }

    public int getOrderCount() { return orderCount; }
    public void setOrderCount(int orderCount) { this.orderCount = orderCount; }

    public int getItemsSold() { return itemsSold; }
    public void setItemsSold(int itemsSold) { this.itemsSold = itemsSold; }

    public double getTotalSales() { return totalSales; }
    public void setTotalSales(double totalSales) { this.totalSales = totalSales; }

    public double getAverageOrder() { return averageOrder; }
    public void setAverageOrder(double averageOrder) { this.averageOrder = averageOrder; }
}