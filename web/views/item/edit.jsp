<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Edit Item | Pahana Edu Billing System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .container {
            max-width: 800px;
            margin: 20px auto;
            padding: 30px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .page-header {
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

        .form-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group.full-width {
            grid-column: span 2;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #495057;
        }

        .form-input, .form-select, .form-textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ced4da;
            border-radius: 5px;
            font-size: 16px;
            transition: border-color 0.3s;
        }

        .form-input:focus, .form-select:focus, .form-textarea:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }

        .form-textarea {
            resize: vertical;
            min-height: 100px;
        }

        .btn-submit {
            background: #3498db;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
        }

        .btn-submit:hover {
            background: #2980b9;
        }

        .btn-cancel {
            background: #6c757d;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-right: 15px;
        }

        .btn-cancel:hover {
            background: #5a6268;
        }

        .form-actions {
            grid-column: span 2;
            display: flex;
            justify-content: flex-end;
            margin-top: 20px;
        }

        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            padding: 12px 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border: 1px solid #f5c6cb;
        }

        .sku-display {
            background-color: #f8f9fa;
            padding: 12px 15px;
            border-radius: 5px;
            border: 1px solid #ced4da;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />

    <div class="container">
        <a href="${pageContext.request.contextPath}/items" class="back-link">
            <img src="${pageContext.request.contextPath}/assets/images/back.png" alt="Back" style="height: 16px; margin-right: 8px;">
            Back to Inventory
        </a>

        <div class="page-header">
            <h1 class="page-title">Edit Item</h1>
        </div>

        <c:if test="${not empty error}">
            <div class="alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/items" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="${item.id}">

            <div class="form-container">
                <div class="form-group">
                    <label class="form-label">SKU</label>
                    <div class="sku-display">${item.sku}</div>
                </div>

                <div class="form-group">
                    <label for="name" class="form-label">Name *</label>
                    <input type="text" id="name" name="name" class="form-input" value="${item.name}" required>
                </div>

                <div class="form-group full-width">
                    <label for="description" class="form-label">Description</label>
                    <textarea id="description" name="description" class="form-textarea">${item.description}</textarea>
                </div>

                <div class="form-group">
                    <label for="price" class="form-label">Price (LKR) *</label>
                    <input type="number" id="price" name="price" class="form-input" step="0.01" min="0" value="${item.price}" required>
                </div>

                <div class="form-group">
                    <label for="stock" class="form-label">Stock *</label>
                    <input type="number" id="stock" name="stock" class="form-input" min="0" value="${item.stock}" required>
                </div>

                <div class="form-group">
                    <label for="minStock" class="form-label">Minimum Stock *</label>
                    <input type="number" id="minStock" name="minStock" class="form-input" min="0" value="${item.minStock}" required>
                </div>

                <div class="form-group">
                    <label for="category" class="form-label">Category *</label>
                    <select id="category" name="category" class="form-select" required>
                        <option value="BOOK" ${item.category == 'BOOK' ? 'selected' : ''}>Book</option>
                        <option value="STATIONERY" ${item.category == 'STATIONERY' ? 'selected' : ''}>Stationery</option>
                        <option value="OTHER" ${item.category == 'OTHER' ? 'selected' : ''}>Other</option>
                    </select>
                </div>

                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/items" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-submit">Update Item</button>
                </div>
            </div>
        </form>
    </div>

    <%--<jsp:include page="../partials/footer.jsp" />--%>
</body>
</html>