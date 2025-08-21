<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Inventory Report | Pahana Edu Billing System</title>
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

        .card-items {
            background: #eafaf1;
            color: #27ae60;
        }

        .card-value {
            background: #e8f4fc;
            color: #3498db;
        }

        .card-categories {
            background: #fef5e7;
            color: #e67e22;
        }

        .card-low {
            background: #fdeded;
            color: #e74c3c;
        }

        .inventory-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .inventory-table th {
            background-color: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #495057;
            border-bottom: 2px solid #e9ecef;
        }

        .inventory-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }

        .inventory-table tr:hover {
            background-color: #f8f9fa;
        }

        .stock-warning {
            color: #e74c3c;
            font-weight: 700;
        }

        .stock-ok {
            color: #27ae60;
        }

        .category-badge {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .category-book {
            background: #e8f4fc;
            color: #3498db;
        }

        .category-stationery {
            background: #fef5e7;
            color: #e67e22;
        }

        .category-other {
            background: #eafaf1;
            color: #27ae60;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .btn-restock {
            background: #3498db;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn-restock:hover {
            background: #2980b9;
        }

        .chart-container {
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            padding: 20px;
            margin-bottom: 30px;
            height: 300px;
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

        .section-title {
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />

    <div class="container">
        <div class="page-header">
            <h1 class="page-title">Inventory Report</h1>
            <a href="#" class="btn-export">
                <img src="${pageContext.request.contextPath}/assets/images/export.png" alt="Export" style="height: 16px; margin-right: 8px;">
                Export Report
            </a>
        </div>

        <div class="summary-cards">
            <div class="summary-card card-items">
                <div class="summary-icon">📦</div>
                <div class="summary-title">Total Items</div>
                <div class="summary-value">${totalItemsCount}</div>
            </div>
            <div class="summary-card card-value">
                <div class="summary-icon">💰</div>
                <div class="summary-title">Inventory Value</div>
                <div class="summary-value">LKR <fmt:formatNumber value="${totalInventoryValue}" pattern="#,##0.00"/></div>
            </div>
            <div class="summary-card card-categories">
                <div class="summary-icon">📚</div>
                <div class="summary-title">Categories</div>
                <div class="summary-value">${categoriesCount}</div>
            </div>
            <div class="summary-card card-low">
                <div class="summary-icon">⚠️</div>
                <div class="summary-title">Low Stock Items</div>
                <div class="summary-value">${lowStockCount}</div>
            </div>
        </div>

        <h2 class="section-title">Inventory Overview</h2>
        <div class="chart-container">
            <div class="chart-placeholder">
                Inventory Chart Visualization Will Appear Here
            </div>
        </div>

        <h2 class="section-title">Inventory Details</h2>
        <table class="inventory-table">
            <thead>
                <tr>
                    <th>SKU</th>
                    <th>Name</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Stock</th>
                    <th>Min Stock</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${inventoryReport}" var="item">
                    <tr>
                        <td>${item.sku}</td>
                        <td>${item.name}</td>
                        <td>
                            <span class="category-badge category-${item.category.toLowerCase()}">
                                ${item.category}
                            </span>
                        </td>
                        <td>LKR <fmt:formatNumber value="${item.price}" pattern="#,##0.00"/></td>
                        <td class="${item.stock <= item.minStock ? 'stock-warning' : 'stock-ok'}">
                            ${item.stock}
                        </td>
                        <td>${item.minStock}</td>
                        <td>
                            <c:choose>
                                <c:when test="${item.stock == 0}">
                                    <span class="stock-warning">Out of Stock</span>
                                </c:when>
                                <c:when test="${item.stock <= item.minStock}">
                                    <span class="stock-warning">Low Stock</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="stock-ok">In Stock</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="action-buttons">
                            <a href="${pageContext.request.contextPath}/items?action=edit&id=${item.id}" class="btn-restock">Restock</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <jsp:include page="../partials/footer.jsp" />
</body>
</html>