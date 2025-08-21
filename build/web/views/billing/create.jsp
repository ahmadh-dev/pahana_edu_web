<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Create Bill | Pahana Edu Billing System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
    <style>
        .container {
            max-width: 1200px;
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
        
        .form-section {
            margin-bottom: 30px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 8px;
        }
        
        .section-title {
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #495057;
        }
        
        .form-select, .form-input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ced4da;
            border-radius: 5px;
            font-size: 16px;
        }
        
        .bill-items {
            margin: 30px 0;
        }
        
        .items-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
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
        
        .item-row select, .item-row input {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ced4da;
            border-radius: 4px;
        }
        
        .btn-remove {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 4px;
            cursor: pointer;
        }
        
        .btn-add-item {
            background: #3498db;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin-bottom: 20px;
        }
        
        .summary-box {
            background: #e8f4fc;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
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
        
        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn-cancel {
            background: #6c757d;
            color: white;
            padding: 12px 25px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
        }
        
        .btn-submit {
            background: #27ae60;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 5px;
            font-weight: 600;
            cursor: pointer;
        }
        
        .range-container {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .range-value {
            min-width: 50px;
            text-align: center;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <%--<jsp:include page="../partials/header.jsp" />--%>
    
    <div class="container">
        <div class="page-header">
            <h1 class="page-title">Create New Bill</h1>
        </div>
        
        <c:if test="${not empty error}">
            <div class="alert-error">${error}</div>
        </c:if>
        
        <form id="billForm" action="${pageContext.request.contextPath}/bills" method="post">
            <div class="form-section">
                <h2 class="section-title">Customer Information</h2>
                
                <div class="form-group">
                    <label for="customerId" class="form-label">Select Customer *</label>
                    <select id="customerId" name="customerId" class="form-select" required>
                        <option value="">-- Select Customer --</option>
                        <c:forEach items="${customers}" var="customer">
                            <option value="${customer.accountNumber}">
                                ${customer.accountNumber} - ${customer.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            
            <div class="form-section">
                <h2 class="section-title">Bill Items</h2>
                
                <button type="button" id="addItem" class="btn-add-item">+ Add Item</button>
                
                <table id="itemTable" class="items-table">
                    <thead>
                        <tr>
                            <th>Item</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Subtotal</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr class="item-row">
                            <td>
                                <select name="itemId" class="item-select" required>
                                    <option value="">-- Select Item --</option>
                                    <c:forEach items="${items}" var="item">
                                        <option value="${item.id}" data-price="${item.price}">
                                            ${item.name} (${item.sku})
                                        </option>
                                    </c:forEach>
                                </select>
                            </td>
                            <td class="price-cell">0.00</td>
                            <td><input type="number" name="quantity" min="1" value="1" class="quantity" required></td>
                            <td class="subtotal">0.00</td>
                            <td><button type="button" class="btn-remove">Remove</button></td>
                        </tr>
                    </tbody>
                </table>
            </div>
            
            <div class="form-section">
                <h2 class="section-title">Bill Summary</h2>
                
                <div class="form-group">
                    <label for="discountSlider" class="form-label">Discount (%)</label>
                    <div class="range-container">
                        <input type="range" id="discountSlider" name="discount" min="0" max="50" value="0" step="0.5">
                        <span id="discountValue" class="range-value">0%</span>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="taxRate" class="form-label">Tax Rate (%)</label>
                    <input type="number" id="taxRate" name="taxRate" min="0" max="30" step="0.1" value="15.0" class="form-input" required>
                </div>
                
                <div class="summary-box">
                    <div class="summary-item">
                        <span>Subtotal:</span>
                        <span id="subtotal">0.00</span>
                    </div>
                    <div class="summary-item">
                        <span>Discount:</span>
                        <span id="discountAmount">0.00</span>
                    </div>
                    <div class="summary-item">
                        <span>Tax:</span>
                        <span id="taxAmount">0.00</span>
                    </div>
                    <div class="summary-total">
                        <span>Total:</span>
                        <span id="totalAmount">0.00</span>
                    </div>
                </div>
            </div>
            
            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/bills" class="btn-cancel">Cancel</a>
                <button type="submit" class="btn-submit">Create Bill</button>
            </div>
        </form>
    </div>
    
    <jsp:include page="../partials/footer.jsp" />
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Initialize bill calculation
            calculateBill();
            
            // Discount slider
            const discountSlider = document.getElementById('discountSlider');
            const discountValue = document.getElementById('discountValue');
            
            discountSlider.addEventListener('input', function() {
                discountValue.textContent = this.value + '%';
                calculateBill();
            });
            
            // Add item row
            document.getElementById('addItem').addEventListener('click', function() {
                const newRow = document.querySelector('.item-row').cloneNode(true);
                newRow.querySelectorAll('input').forEach(input => input.value = '');
                newRow.querySelector('.subtotal').textContent = '0.00';
                document.querySelector('#itemTable tbody').appendChild(newRow);
                addRowEventListeners(newRow);
            });
            
            // Initialize event listeners
            document.querySelectorAll('.item-row').forEach(addRowEventListeners);
        });
        
        function addRowEventListeners(row) {
            row.querySelector('.btn-remove').addEventListener('click', function() {
                if (document.querySelectorAll('.item-row').length > 1) {
                    row.remove();
                    calculateBill();
                }
            });
            
            row.querySelector('.item-select').addEventListener('change', function() {
                const price = this.options[this.selectedIndex].dataset.price || 0;
                row.querySelector('.price-cell').textContent = parseFloat(price).toFixed(2);
                calculateBill();
            });
            
            row.querySelector('.quantity').addEventListener('input', calculateBill);
        }
        
        function calculateBill() {
            let subtotal = 0;
            
            document.querySelectorAll('.item-row').forEach(row => {
                const priceCell = row.querySelector('.price-cell');
                const quantityInput = row.querySelector('.quantity');
                const subtotalCell = row.querySelector('.subtotal');
                
                if (priceCell && quantityInput && subtotalCell) {
                    const price = parseFloat(priceCell.textContent) || 0;
                    const quantity = parseInt(quantityInput.value) || 0;
                    const rowSubtotal = price * quantity;
                    
                    subtotalCell.textContent = rowSubtotal.toFixed(2);
                    subtotal += rowSubtotal;
                }
            });
            
            const discount = parseFloat(document.getElementById('discountSlider').value) || 0;
            const discountAmount = subtotal * (discount / 100);
            const taxable = subtotal - discountAmount;
            const taxRate = parseFloat(document.getElementById('taxRate').value) || 15.0;
            const taxAmount = taxable * (taxRate / 100);
            const total = taxable + taxAmount;
            
            document.getElementById('subtotal').textContent = subtotal.toFixed(2);
            document.getElementById('discountAmount').textContent = discountAmount.toFixed(2);
            document.getElementById('taxAmount').textContent = taxAmount.toFixed(2);
            document.getElementById('totalAmount').textContent = total.toFixed(2);
        }
    </script>
</body>
</html>