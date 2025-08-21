<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
        // Check if user is logged in
        String username = (String) session.getAttribute("username");
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>
    
    
    
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Dashboard | Pahana Edu Billing System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dashboard.css">
    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
</head>
<body>
    <!-- Header -->
    <header class="dashboard-header">
        <div class="header-left">
            <img src="${pageContext.request.contextPath}/assets/images/logo.png" alt="Pahana Edu Logo" class="logo">
            <h1>Pahana Edu Billing System</h1>
        </div>
        <div class="header-right">
            <div class="user-info">
                <span class="username">${sessionScope.user.username}</span>
                <span class="role">(${sessionScope.user.role})</span>
            </div>
            <form action="${pageContext.request.contextPath}/logout" method="post">
                <button type="submit" class="btn-logout">
                    <img src="${pageContext.request.contextPath}/assets/images/logout.png" alt="Logout">
                    Logout
                </button>
            </form>
        </div>
    </header>

    <!-- Main Content -->
    <div class="dashboard-container">
        <!-- Sidebar Navigation -->
        <nav class="sidebar">
            <ul>
                <li class="active">
                    <a href="${pageContext.request.contextPath}/home">
                        <img src="${pageContext.request.contextPath}/assets/images/dashboard.png" alt="Dashboard">
                        Dashboard
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/customers">
                        <img src="${pageContext.request.contextPath}/assets/images/customers.png" alt="Customers">
                        Customers
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/items">
                        <img src="${pageContext.request.contextPath}/assets/images/items.png" alt="Items">
                        Inventory
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/billing/create">
                        <img src="${pageContext.request.contextPath}/assets/images/billing.png" alt="Billing">
                        Create Bill
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/bills">
                        <img src="${pageContext.request.contextPath}/assets/images/transactions.png" alt="Transactions">
                        Transactions
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/reports/sales">
                        <img src="${pageContext.request.contextPath}/assets/images/reports.png" alt="Reports">
                        Reports
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/help">
                        <img src="${pageContext.request.contextPath}/assets/images/help.png" alt="Help">
                        Help & Support
                    </a>
                </li>
            </ul>
        </nav>

        <!-- Main Content Area -->
        <main class="content">
            <div class="dashboard-cards">
                <!-- Card 1: Today's Sales -->
                <div class="card sales-card">
                    <div class="card-icon">
                        <img src="${pageContext.request.contextPath}/assets/images/sales.png" alt="Sales">
                    </div>
                    <div class="card-content">
                        <h3>Today's Sales</h3>
                        <p class="card-value">LKR ${todaySales}</p>
                        <p class="card-info">${todayBillsCount} transactions</p>
                    </div>
                </div>

                <!-- Card 2: Pending Bills -->
                <div class="card pending-card">
                    <div class="card-icon">
                        <img src="${pageContext.request.contextPath}/assets/images/pending.png" alt="Pending">
                    </div>
                    <div class="card-content">
                        <h3>Pending Bills</h3>
                        <p class="card-value">${pendingBillsCount}</p>
                        <p class="card-info">LKR ${pendingAmount}</p>
                    </div>
                </div>

                <!-- Card 3: Low Stock Items -->
                <div class="card stock-card">
                    <div class="card-icon">
                        <img src="${pageContext.request.contextPath}/assets/images/stock.png" alt="Stock">
                    </div>
                    <div class="card-content">
                        <h3>Low Stock Items</h3>
                        <p class="card-value">${lowStockCount}</p>
                        <p class="card-info">Need attention</p>
                    </div>
                </div>

                <!-- Card 4: Total Customers -->
                <div class="card customer-card">
                    <div class="card-icon">
                        <img src="${pageContext.request.contextPath}/assets/images/customers.png" alt="Customers">
                    </div>
                    <div class="card-content">
                        <h3>Total Customers</h3>
                        <p class="card-value">${customerCount}</p>
                        <p class="card-info">Active accounts</p>
                    </div>
                </div>
            </div>

            <!-- Recent Transactions -->
            <div class="recent-transactions">
                <h2>Recent Transactions</h2>
                <table>
                    <thead>
                        <tr>
                            <th>Bill ID</th>
                            <th>Customer</th>
                            <th>Date</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${recentBills}" var="bill">
                            <tr>
                                <td>INV-${bill.id}</td>
                                <td>${bill.customerName}</td>
                                <td>${bill.formattedDate}</td>
                                <td>LKR ${bill.finalAmount}</td>
                                <td>
                                    <span class="status ${bill.paymentStatus.toLowerCase()}">
                                        ${bill.paymentStatus}
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                <div class="view-all">
                    <a href="${pageContext.request.contextPath}/bills">View All Transactions →</a>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="quick-actions">
                <h2>Quick Actions</h2>
                <div class="action-buttons">
                    <a href="${pageContext.request.contextPath}/customers/add" class="action-btn">
                        <img src="${pageContext.request.contextPath}/assets/images/add-customer.png" alt="Add Customer">
                        Add Customer
                    </a>
                    <a href="${pageContext.request.contextPath}/items/add" class="action-btn">
                        <img src="${pageContext.request.contextPath}/assets/images/add-item.png" alt="Add Item">
                        Add Item
                    </a>
                    <a href="${pageContext.request.contextPath}/billing/create" class="action-btn">
                        <img src="${pageContext.request.contextPath}/assets/images/new-bill.png" alt="Create Bill">
                        Create New Bill
                    </a>
                    <a href="${pageContext.request.contextPath}/reports/sales" class="action-btn">
                        <img src="${pageContext.request.contextPath}/assets/images/sales-report.png" alt="Sales Report">
                        Generate Sales Report
                    </a>
                </div>
            </div>

            <!-- Low Stock Alert -->
            <c:if test="${not empty lowStockItems}">
                <div class="stock-alert">
                    <h2>Low Stock Items</h2>
                    <table>
                        <thead>
                            <tr>
                                <th>Item</th>
                                <th>SKU</th>
                                <th>Current Stock</th>
                                <th>Minimum Required</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${lowStockItems}" var="item">
                                <tr>
                                    <td>${item.name}</td>
                                    <td>${item.sku}</td>
                                    <td class="stock-warning">${item.stock}</td>
                                    <td>${item.minStock}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/items/edit?id=${item.id}" class="btn-edit">
                                            Restock
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>
        </main>
    </div>

    <!-- Footer -->
    <footer class="dashboard-footer">
        <p>Pahana Edu Billing System &copy; 2025 | Cardiff Metropolitan University - CIS6003 Advanced Programming</p>
        <p>Module Leader: priyanga@icbteampus.edu.lk | Academic Year: 2024-25 | Semester: 1</p>
    </footer>
</body>
</html>