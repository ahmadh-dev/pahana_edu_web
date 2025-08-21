<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Reports Dashboard | Pahana Edu Billing System</title>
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

        .reports-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }

        .report-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            padding: 25px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border-left: 4px solid #3498db;
            text-decoration: none;
            color: inherit;
            display: block;
        }

        .report-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 20px rgba(0,0,0,0.12);
            text-decoration: none;
            color: inherit;
        }

        .report-card.sales {
            border-left-color: #3498db;
        }

        .report-card.inventory {
            border-left-color: #27ae60;
        }

        .report-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
            display: block;
        }

        .sales .report-icon {
            color: #3498db;
        }

        .inventory .report-icon {
            color: #27ae60;
        }

        .report-title {
            font-size: 1.4rem;
            font-weight: 600;
            margin-bottom: 10px;
            color: #2c3e50;
        }

        .report-description {
            color: #6c757d;
            line-height: 1.5;
            margin-bottom: 15px;
        }

        .report-stats {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }

        .stat {
            text-align: center;
        }

        .stat-value {
            font-size: 1.2rem;
            font-weight: 700;
            color: #2c3e50;
        }

        .stat-label {
            font-size: 0.85rem;
            color: #6c757d;
        }

        .quick-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            padding: 20px;
            text-align: center;
        }

        .stat-card .value {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .stat-card .label {
            color: #6c757d;
            font-size: 0.9rem;
        }

        .section-title {
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }

        @media (max-width: 768px) {
            .reports-grid {
                grid-template-columns: 1fr;
            }

            .quick-stats {
                grid-template-columns: repeat(2, 1fr);
            }
        }
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />

    <div class="container">
        <div class="page-header">
            <h1 class="page-title">Reports Dashboard</h1>
        </div>

        <div class="quick-stats">
            <div class="stat-card">
                <div class="value">LKR <fmt:formatNumber value="${totalRevenue}" pattern="#,##0.00"/></div>
                <div class="label">Total Revenue</div>
            </div>
            <div class="stat-card">
                <div class="value">${totalItems}</div>
                <div class="label">Inventory Items</div>
            </div>
            <div class="stat-card">
                <div class="value">${lowStockItems}</div>
                <div class="label">Low Stock Items</div>
            </div>
            <div class="stat-card">
                <div class="value">${totalCustomers}</div>
                <div class="label">Active Customers</div>
            </div>
        </div>

        <h2 class="section-title">Available Reports</h2>

        <div class="reports-grid">
            <a href="${pageContext.request.contextPath}/reports?type=sales" class="report-card sales">
                <span class="report-icon">📊</span>
                <h3 class="report-title">Sales Report</h3>
                <p class="report-description">
                    View detailed sales information, revenue trends, and customer purchase history.
                    Analyze performance over custom date ranges.
                </p>
                <div class="report-stats">
                    <div class="stat">
                        <div class="stat-value">${salesCount}</div>
                        <div class="stat-label">This Month</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value">LKR <fmt:formatNumber value="${monthlyRevenue}" pattern="#,##0.00"/></div>
                        <div class="stat-label">Revenue</div>
                    </div>
                </div>
            </a>

            <a href="${pageContext.request.contextPath}/reports?type=inventory" class="report-card inventory">
                <span class="report-icon">📦</span>
                <h3 class="report-title">Inventory Report</h3>
                <p class="report-description">
                    Monitor stock levels, track inventory value, and identify items that need restocking.
                    View product performance metrics.
                </p>
                <div class="report-stats">
                    <div class="stat">
                        <div class="stat-value">${inventoryValue}</div>
                        <div class="stat-label">Total Value</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value">${lowStockCount}</div>
                        <div class="stat-label">Low Stock</div>
                    </div>
                </div>
            </a>
        </div>
    </div>

    <jsp:include page="../partials/footer.jsp" />
</body>
</html>