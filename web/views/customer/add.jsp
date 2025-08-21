<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Add Customer | Pahana Edu Billing System</title>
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
        
        .form-input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ced4da;
            border-radius: 5px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        .form-input:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }
        
        .form-textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ced4da;
            border-radius: 5px;
            font-size: 16px;
            resize: vertical;
            min-height: 100px;
        }
        
        .btn-submit {
            background: #27ae60;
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
            background: #219653;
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
    </style>
</head>
<body>
    <jsp:include page="../partials/header.jsp" />
    
    <div class="container">
        <a href="${pageContext.request.contextPath}/customers" class="back-link">
            <img src="${pageContext.request.contextPath}/assets/images/back.png" alt="Back" style="height: 16px; margin-right: 8px;">
            Back to Customers
        </a>
        
        <div class="page-header">
            <h1 class="page-title">Add New Customer</h1>
        </div>
        
        <c:if test="${not empty error}">
            <div class="alert-error">${error}</div>
        </c:if>
        
        <form action="${pageContext.request.contextPath}/customers" method="post">
            <input type="hidden" name="action" value="add">
            
            <div class="form-container">
                <div class="form-group">
                    <label for="accountNumber" class="form-label">Account Number *</label>
                    <input type="text" id="accountNumber" name="accountNumber" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label for="name" class="form-label">Full Name *</label>
                    <input type="text" id="name" name="name" class="form-input" required>
                </div>
                
                <div class="form-group full-width">
                    <label for="address" class="form-label">Address *</label>
                    <textarea id="address" name="address" class="form-textarea" required></textarea>
                </div>
                
                <div class="form-group">
                    <label for="telephone" class="form-label">Telephone *</label>
                    <input type="tel" id="telephone" name="telephone" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label for="email" class="form-label">Email</label>
                    <input type="email" id="email" name="email" class="form-input">
                </div>
                
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/customers" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-submit">Add Customer</button>
                </div>
            </div>
        </form>
    </div>
    
    <%--<jsp:include page="../partials/footer.jsp" />--%>
</body>
</html>