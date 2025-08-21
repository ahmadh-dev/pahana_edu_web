<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Customers | Pahana Edu Billing System</title>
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

        .customer-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .customer-table th {
            background-color: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #495057;
            border-bottom: 2px solid #e9ecef;
        }

        .customer-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }

        .customer-table tr:hover {
            background-color: #f8f9fa;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .btn-edit {
            background: #3498db;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn-edit:hover {
            background: #2980b9;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            font-style: italic;
        }
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />

    <div class="container">
        <div class="page-header">
            <h1 class="page-title">Customer Management</h1>
            <a href="${pageContext.request.contextPath}/views/customer/add.jsp" class="btn-add">
                <img src="${pageContext.request.contextPath}/assets/images/add-user.png" alt="Add Customer" style="height: 16px; margin-right: 8px;">
                Add New Customer
            </a>
        </div>

        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <c:choose>
            <c:when test="${not empty customers}">
                <table class="customer-table">
                    <thead>
                        <tr>
                            <th>Account Number</th>
                            <th>Name</th>
                            <th>Address</th>
                            <th>Telephone</th>
                            <th>Email</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${customers}" var="customer">
                            <tr>
                                <td>${customer.accountNumber}</td>
                                <td>${customer.name}</td>
                                <td>${customer.address}</td>
                                <td>${customer.telephone}</td>
                                <td>${customer.email}</td>
                                <td class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/customers?action=edit&account=${customer.accountNumber}" class="btn-edit">Edit</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <img src="${pageContext.request.contextPath}/assets/images/no-data.png" alt="No customers" style="height: 80px; margin-bottom: 15px;">
                    <p>No customers found. Add your first customer to get started.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%--<jsp:include page="../partials/footer.jsp" />--%>
</body>
</html>