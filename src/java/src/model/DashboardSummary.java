package src.model;

public class DashboardSummary {
    private double todaySales;
    private int todayBillsCount;
    private int pendingBillsCount;
    private double pendingAmount;
    private int lowStockCount;
    private int customerCount;

    // Constructors
    public DashboardSummary() {}

    public DashboardSummary(double todaySales, int todayBillsCount,
                            int pendingBillsCount, double pendingAmount,
                            int lowStockCount, int customerCount) {
        this.todaySales = todaySales;
        this.todayBillsCount = todayBillsCount;
        this.pendingBillsCount = pendingBillsCount;
        this.pendingAmount = pendingAmount;
        this.lowStockCount = lowStockCount;
        this.customerCount = customerCount;
    }

    // Getters and Setters
    public double getTodaySales() { return todaySales; }
    public void setTodaySales(double todaySales) { this.todaySales = todaySales; }

    public int getTodayBillsCount() { return todayBillsCount; }
    public void setTodayBillsCount(int todayBillsCount) { this.todayBillsCount = todayBillsCount; }

    public int getPendingBillsCount() { return pendingBillsCount; }
    public void setPendingBillsCount(int pendingBillsCount) { this.pendingBillsCount = pendingBillsCount; }

    public double getPendingAmount() { return pendingAmount; }
    public void setPendingAmount(double pendingAmount) { this.pendingAmount = pendingAmount; }

    public int getLowStockCount() { return lowStockCount; }
    public void setLowStockCount(int lowStockCount) { this.lowStockCount = lowStockCount; }

    public int getCustomerCount() { return customerCount; }
    public void setCustomerCount(int customerCount) { this.customerCount = customerCount; }
}