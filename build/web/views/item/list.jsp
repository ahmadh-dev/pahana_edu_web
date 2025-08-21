<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Inventory | Pahana Edu Billing System</title>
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

        .item-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .item-table th {
            background-color: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #495057;
            border-bottom: 2px solid #e9ecef;
        }

        .item-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }

        .item-table tr:hover {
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

        .btn-delete {
            background: #e74c3c;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn-edit:hover {
            background: #2980b9;
        }

        .btn-delete:hover {
            background: #c0392b;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            font-style: italic;
        }

        .stock-warning {
            color: #e74c3c;
            font-weight: 700;
        }

        .stock-ok {
            color: #27ae60;
        }

        .search-bar {
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
        }

        .search-input {
            flex: 1;
            padding: 10px 15px;
            border: 1px solid #ced4da;
            border-radius: 5px;
            font-size: 16px;
        }

        .search-btn {
            background: #6c757d;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />

    <div class="container">
        <div class="page-header">
            <h1 class="page-title">Inventory Management</h1>
            <a href="${pageContext.request.contextPath}/items?action=add" class="btn-add">
                <img src="${pageContext.request.contextPath}/assets/images/add-item.png" alt="Add Item" style="height: 16px; margin-right: 8px;">
                Add New Item
            </a>
        </div>

        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <div class="search-bar">
            <input type="text" class="search-input" placeholder="Search items...">
            <button class="search-btn">Search</button>
        </div>

        <c:choose>
            <c:when test="${not empty items}">
                <table class="item-table">
                    <thead>
                        <tr>
                            <th>SKU</th>
                            <th>Name</th>
                            <th>Description</th>
                            <th>Price</th>
                            <th>Stock</th>
                            <th>Category</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${items}" var="item">
                            <tr>
                                <td>${item.sku}</td>
                                <td>${item.name}</td>
                                <td>${item.description}</td>
                                <td>LKR ${item.price}</td>
                                <td class="${item.stock <= item.minStock ? 'stock-warning' : 'stock-ok'}">
                                    ${item.stock}
                                    <c:if test="${item.stock <= item.minStock}">
                                        <span style="font-size: 12px; display: block;">(Low stock)</span>
                                    </c:if>
                                </td>
                                <td>${item.category}</td>
                                <td class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/items?action=edit&id=${item.id}" class="btn-edit">Edit</a>
                                    <a href="${pageContext.request.contextPath}/items?action=delete&id=${item.id}" class="btn-delete" onclick="return confirm('Are you sure you want to delete this item?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <img src="${pageContext.request.contextPath}/assets/images/no-data.png" alt="No items" style="height: 80px; margin-bottom: 15px;">
                    <p>No items found. Add your first item to get started.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%--<jsp:include page="../partials/footer.jsp" />--%>
</body>
</html>