<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Sales Report | Pahana Edu Billing System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }

        .page-title {
            color: #2c3e50;
            margin: 0;
        }

        .btn-export {
            background: #27ae60;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
        }

        .btn-export:hover {
            background: #219653;
        }

        .filters {
            display: flex;
            gap: 15px;
            margin-bottom: 30px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .filter-group {
            flex: 1;
        }

        .filter-label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #495057;
        }

        .filter-input, .filter-select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ced4da;
            border-radius: 5px;
        }

        .filter-btn {
            background: #3498db;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            align-self: flex-end;
        }

        .summary-cards {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .summary-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            padding: 20px;
            text-align: center;
        }

        .summary-icon {
            font-size: 2rem;
            margin-bottom: 15px;
            color: #3498db;
        }

        .summary-title {
            font-size: 1rem;
            color: #6c757d;
            margin-bottom: 10px;
        }

        .summary-value {
            font-size: 1.8rem;
            font-weight: 700;
            color: #2c3e50;
        }

        .chart-container {
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            padding: 20px;
            margin-bottom: 30px;
            height: 400px;
        }

        .chart-placeholder {
            height: 100%;
            background: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #6c757d;
            font-style: italic;
        }

        .report-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .report-table th {
            background-color: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #495057;
            border-bottom: 2px solid #e9ecef;
        }

        .report-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }

        .report-table tr:hover {
            background-color: #f8f9fa;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            font-style: italic;
        }

        .tabs {
            display: flex;
            margin-bottom: 20px;
            border-bottom: 1px solid #dee2e6;
        }

        .tab {
            padding: 10px 20px;
            cursor: pointer;
            border-bottom: 3px solid transparent;
        }

        .tab.active {
            border-bottom-color: #3498db;
            color: #3498db;
            font-weight: 600;
        }

        .tab-content {
            display: none;
        }

        .tab-content.active {
            display: block;
        }

        .status-paid {
            color: #27ae60;
            font-weight: 600;
        }

        .status-pending {
            color: #e67e22;
            font-weight: 600;
        }

        .status-partial {
            color: #3498db;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />

    <div class="container">
        <div class="page-header">
            <h1 class="page-title">Sales Reports</h1>
            <a href="#" class="btn-export">
                <img src="${pageContext.request.contextPath}/assets/images/export.png" alt="Export" style="height: 16px; margin-right: 8px;">
                Export Report
            </a>
        </div>

        <form method="post" action="${pageContext.request.contextPath}/reports">
            <input type="hidden" name="reportType" value="sales">
            <div class="filters">
                <div class="filter-group">
                    <label class="filter-label">Date From</label>
                    <input type="date" class="filter-input" name="startDate" value="${startDate}">
                </div>
                <div class="filter-group">
                    <label class="filter-label">Date To</label>
                    <input type="date" class="filter-input" name="endDate" value="${endDate}">
                </div>
                <div class="filter-group">
                    <label class="filter-label">Report Type</label>
                    <select class="filter-select" name="reportType">
                        <option value="daily">Daily Sales</option>
                        <option value="weekly">Weekly Summary</option>
                        <option value="monthly">Monthly Summary</option>
                        <option value="yearly">Yearly Summary</option>
                    </select>
                </div>
                <button type="submit" class="filter-btn">Generate Report</button>
            </div>
        </form>

        <div class="summary-cards">
            <div class="summary-card">
                <div class="summary-icon">💰</div>
                <div class="summary-title">Total Sales</div>
                <div class="summary-value">LKR <fmt:formatNumber value="${salesReport.totalSales}" pattern="#,##0.00"/></div>
            </div>
            <div class="summary-card">
                <div class="summary-icon">📊</div>
                <div class="summary-title">Average Order</div>
                <div class="summary-value">LKR <fmt:formatNumber value="${salesReport.averageOrderValue}" pattern="#,##0.00"/></div>
            </div>
            <div class="summary-card">
                <div class="summary-icon">📦</div>
                <div class="summary-title">Items Sold</div>
                <div class="summary-value">${salesReport.totalItemsSold}</div>
            </div>
            <div class="summary-card">
                <div class="summary-icon">👥</div>
                <div class="summary-title">Customers</div>
                <div class="summary-value">${salesReport.totalCustomers}</div>
            </div>
        </div>

        <div class="tabs">
            <div class="tab active" data-tab="chart">Charts</div>
            <div class="tab" data-tab="table">Data Table</div>
            <div class="tab" data-tab="details">Detailed Report</div>
        </div>

        <div class="tab-content active" id="chart-tab">
            <div class="chart-container">
                <div class="chart-placeholder">
                    Sales Chart Visualization Will Appear Here
                </div>
            </div>
        </div>

        <div class="tab-content" id="table-tab">
            <c:choose>
                <c:when test="${not empty salesReport.dailySummaries}">
                    <table class="report-table">
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Orders</th>
                                <th>Items Sold</th>
                                <th>Total Sales</th>
                                <th>Average Order</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${salesReport.dailySummaries}" var="summary">
                                <tr>
                                    <!-- Use toString() to display LocalDate without formatting -->
                                    <td>${summary.date}</td>
                                    <td>${summary.orderCount}</td>
                                    <td>${summary.itemsSold}</td>
                                    <td>LKR <fmt:formatNumber value="${summary.totalSales}" pattern="#,##0.00"/></td>
                                    <td>LKR <fmt:formatNumber value="${summary.averageOrder}" pattern="#,##0.00"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="no-data">No sales data available for the selected period</div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="tab-content" id="details-tab">
            <c:choose>
                <c:when test="${not empty salesReport.invoices}">
                    <table class="report-table">
                        <thead>
                            <tr>
                                <th>Invoice #</th>
                                <th>Date</th>
                                <th>Customer</th>
                                <th>Items</th>
                                <th>Amount</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${salesReport.invoices}" var="invoice">
                                <tr>
                                    <td>${invoice.invoiceNumber}</td>
                                    <!-- Use toString() to display LocalDate without formatting -->
                                    <td>${invoice.date}</td>
                                    <td>${invoice.customerName}</td>
                                    <td>${invoice.itemCount}</td>
                                    <td>LKR <fmt:formatNumber value="${invoice.amount}" pattern="#,##0.00"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${invoice.status == 'PAID'}">
                                                <span class="status-paid">${invoice.status}</span>
                                            </c:when>
                                            <c:when test="${invoice.status == 'PENDING'}">
                                                <span class="status-pending">${invoice.status}</span>
                                            </c:when>
                                            <c:when test="${invoice.status == 'PARTIAL'}">
                                                <span class="status-partial">${invoice.status}</span>
                                            </c:when>
                                            <c:otherwise>
                                                ${invoice.status}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="no-data">No invoice data available for the selected period</div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <jsp:include page="../partials/footer.jsp" />

    <script>
        // Tab functionality
        document.querySelectorAll('.tab').forEach(tab => {
            tab.addEventListener('click', function() {
                // Remove active class from all tabs
                document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
                // Add active class to clicked tab
                this.classList.add('active');

                // Hide all tab content
                document.querySelectorAll('.tab-content').forEach(content => content.classList.remove('active'));
                // Show the corresponding tab content
                document.getElementById(this.dataset.tab + '-tab').classList.add('active');
            });
        });

        // Set default dates if not already set
        window.addEventListener('DOMContentLoaded', function() {
            const startDateInput = document.querySelector('input[name="startDate"]');
            const endDateInput = document.querySelector('input[name="endDate"]');

            if (!startDateInput.value) {
                const thirtyDaysAgo = new Date();
                thirtyDaysAgo.setDate(thirtyDaysAgo.getDate() - 30);
                startDateInput.value = thirtyDaysAgo.toISOString().split('T')[0];
            }

            if (!endDateInput.value) {
                const today = new Date();
                endDateInput.value = today.toISOString().split('T')[0];
            }
        });
    </script>
</body>
</html>