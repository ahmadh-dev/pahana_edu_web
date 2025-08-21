<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Bill | Pahana Edu Billing System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .container {
            max-width: 1000px;
            margin: 20px auto;
            padding: 30px;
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

        .back-link {
            color: #6c757d;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .back-link:hover {
            color: #495057;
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

        .bill-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-bottom: 30px;
        }

        .bill-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
        }

        .section-title {
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid #e9ecef;
        }

        .detail-label {
            font-weight: 600;
            color: #495057;
        }

        .detail-value {
            color: #6c757d;
        }

        .items-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }

        .items-table th {
            background-color: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #495057;
            border-bottom: 2px solid #e9ecef;
        }

        .items-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }

        .summary-box {
            background: #e8f4fc;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            font-size: 1.2em;
            font-weight: 600;
            padding-top: 15px;
            border-top: 2px solid #b8d4f0;
            margin-top: 15px;
        }

        .action-buttons {
            display: flex;
            justify-content: flex-end;
            gap: 15px;
        }

        .btn-print {
            background: #3498db;
            color: white;
            padding: 12px 25px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
        }

        .btn-email {
            background: #27ae60;
            color: white;
            padding: 12px 25px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
        }

        .btn-back {
            background: #6c757d;
            color: white;
            padding: 12px 25px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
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
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />

    <div class="container">
        <a href="${pageContext.request.contextPath}/bills" class="back-link">
            <img src="${pageContext.request.contextPath}/assets/images/back.png" alt="Back" style="height: 16px; margin-right: 8px;">
            Back to Bills
        </a>

        <div class="page-header">
            <h1 class="page-title">Invoice #INV-${bill.id}</h1>
            <span class="status-badge status-${bill.paymentStatus.toLowerCase()}">${bill.paymentStatus}</span>
        </div>

        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <div class="bill-details">
            <div class="bill-section">
                <h2 class="section-title">Customer Information</h2>
                <div class="detail-row">
                    <span class="detail-label">Account Number:</span>
                    <span class="detail-value">${bill.customerId}</span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Name:</span>
                    <span class="detail-value">${bill.customerName}</span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Bill Date:</span>
                    <span class="detail-value">${bill.billDate}</span>
                </div>
            </div>

            <div class="bill-section">
                <h2 class="section-title">Invoice Details</h2>
                <div class="detail-row">
                    <span class="detail-label">Invoice Number:</span>
                    <span class="detail-value">INV-${bill.id}</span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Status:</span>
                    <span class="detail-value status-badge status-${bill.paymentStatus.toLowerCase()}">${bill.paymentStatus}</span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Created Date:</span>
                    <span class="detail-value">${bill.createdAt}</span>
                </div>
            </div>
        </div>

        <h2 class="section-title">Items</h2>
        <table class="items-table">
            <thead>
                <tr>
                    <th>Item</th>
                    <th>SKU</th>
                    <th>Unit Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${billItems}" var="item">
                    <tr>
                        <td>${item.itemName}</td>
                        <td>${item.sku}</td>
                        <td>LKR <fmt:formatNumber value="${item.unitPrice}" pattern="#,##0.00"/></td>
                        <td>${item.quantity}</td>
                        <td>LKR <fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <div class="summary-box">
            <div class="summary-item">
                <span>Subtotal:</span>
                <span>LKR <fmt:formatNumber value="${bill.totalAmount}" pattern="#,##0.00"/></span>
            </div>
            <div class="summary-item">
                <span>Discount (${bill.discount}%):</span>
                <span>LKR <fmt:formatNumber value="${bill.totalAmount * (bill.discount / 100)}" pattern="#,##0.00"/></span>
            </div>
            <div class="summary-item">
                <span>Tax (${bill.taxRate}%):</span>
                <span>LKR <fmt:formatNumber value="${bill.finalAmount - bill.totalAmount}" pattern="#,##0.00"/></span>
            </div>
            <div class="summary-total">
                <span>Total Amount:</span>
                <span>LKR <fmt:formatNumber value="${bill.finalAmount}" pattern="#,##0.00"/></span>
            </div>
        </div>

        <div class="action-buttons">
            <a href="${pageContext.request.contextPath}/bills" class="btn-back">
                <img src="${pageContext.request.contextPath}/assets/images/back.png" alt="Back" style="height: 16px; margin-right: 8px;">
                Back to Bills
            </a>
            <a href="#" class="btn-print" onclick="window.print()">
                <img src="${pageContext.request.contextPath}/assets/images/print.png" alt="Print" style="height: 16px; margin-right: 8px;">
                Print Invoice
            </a>
            <a href="#" class="btn-email">
                <img src="${pageContext.request.contextPath}/assets/images/email.png" alt="Email" style="height: 16px; margin-right: 8px;">
                Email Invoice
            </a>
        </div>
    </div>

    <jsp:include page="../partials/footer.jsp" />
</body>
</html>