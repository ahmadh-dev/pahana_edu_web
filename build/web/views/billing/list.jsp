<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Bills | Pahana Edu Billing System</title>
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

        .btn-add {
            background: #27ae60;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
        }

        .btn-add:hover {
            background: #219653;
        }

        .alert {
            padding: 12px 15px;
            margin-bottom: 20px;
            border-radius: 5px;
        }

        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .filters {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
            padding: 15px;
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
            padding: 8px 12px;
            border: 1px solid #ced4da;
            border-radius: 5px;
        }

        .filter-btn {
            background: #3498db;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            align-self: flex-end;
        }

        .bills-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .bills-table th {
            background-color: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #495057;
            border-bottom: 2px solid #e9ecef;
        }

        .bills-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }

        .bills-table tr:hover {
            background-color: #f8f9fa;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .btn-view {
            background: #3498db;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn-print {
            background: #6c757d;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn-view:hover {
            background: #2980b9;
        }

        .btn-print:hover {
            background: #5a6268;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            font-style: italic;
        }

        .status-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .status-pending {
            background: #fef5e7;
            color: #e67e22;
        }

        .status-paid {
            background: #eafaf1;
            color: #27ae60;
        }

        .status-partial {
            background: #e8f4fc;
            color: #2980b9;
        }

        .pagination {
            display: flex;
            justify-content: center;
            margin-top: 30px;
            gap: 10px;
        }

        .page-link {
            padding: 8px 12px;
            border: 1px solid #dee2e6;
            border-radius: 5px;
            text-decoration: none;
            color: #3498db;
        }

        .page-link.active {
            background: #3498db;
            color: white;
            border-color: #3498db;
        }

        .page-link:hover {
            background: #f8f9fa;
        }
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />

    <div class="container">
        <div class="page-header">
            <h1 class="page-title">Bills & Transactions</h1>
            <a href="${pageContext.request.contextPath}/bills?action=create" class="btn-add">
                <img src="${pageContext.request.contextPath}/assets/images/new-bill.png" alt="Create Bill" style="height: 16px; margin-right: 8px;">
                Create New Bill
            </a>
        </div>

        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <div class="filters">
            <div class="filter-group">
                <label class="filter-label">Date From</label>
                <input type="date" class="filter-input" name="dateFrom">
            </div>
            <div class="filter-group">
                <label class="filter-label">Date To</label>
                <input type="date" class="filter-input" name="dateTo">
            </div>
            <div class="filter-group">
                <label class="filter-label">Status</label>
                <select class="filter-select" name="status">
                    <option value="">All Status</option>
                    <option value="PENDING">Pending</option>
                    <option value="PAID">Paid</option>
                    <option value="PARTIAL">Partial</option>
                </select>
            </div>
            <button class="filter-btn">Apply Filters</button>
        </div>

        <c:choose>
            <c:when test="${not empty bills}">
                <table class="bills-table">
                    <thead>
                        <tr>
                            <th>Bill ID</th>
                            <th>Customer</th>
                            <th>Date</th>
                            <th>Amount</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${bills}" var="bill">
                            <tr>
                                <td>INV-${bill.id}</td>
                                <td>${bill.customerName}</td>
                                <td>${bill.billDate}</td>
                                <td>LKR <fmt:formatNumber value="${bill.finalAmount}" pattern="#,##0.00"/></td>
                                <td>
                                    <span class="status-badge status-${bill.paymentStatus.toLowerCase()}">
                                        ${bill.paymentStatus}
                                    </span>
                                </td>
                                <td class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/bills?action=view&id=${bill.id}" class="btn-view">View</a>
                                    <a href="#" class="btn-print" onclick="window.print()">Print</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

                <div class="pagination">
                    <a href="#" class="page-link">&laquo;</a>
                    <a href="#" class="page-link active">1</a>
                    <a href="#" class="page-link">2</a>
                    <a href="#" class="page-link">3</a>
                    <a href="#" class="page-link">&raquo;</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <img src="${pageContext.request.contextPath}/assets/images/no-data.png" alt="No bills" style="height: 80px; margin-bottom: 15px;">
                    <p>No bills found. Create your first bill to get started.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <jsp:include page="../partials/footer.jsp" />
</body>
</html>