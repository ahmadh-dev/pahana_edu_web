<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Dashboard | Pahana Edu Billing System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f5f7f9;
            color: #333;
            padding-top: 70px;
            padding-left: 250px;
            min-height: 100vh;
        }

        /* Header Styles */
        .dashboard-header {
            background: linear-gradient(135deg, #2c3e50 0%, #4a6580 100%);
            color: white;
            padding: 15px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
            height: 70px;
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .logo {
            height: 40px;
            width: auto;
        }

        .header-left h1 {
            font-size: 1.5rem;
            font-weight: 600;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-info {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            font-size: 0.9rem;
        }

        .username {
            font-weight: 600;
        }

        .role {
            font-size: 0.8rem;
            opacity: 0.9;
        }

        .btn-logout {
            background: rgba(255, 255, 255, 0.15);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
        }

        .btn-logout:hover {
            background: rgba(255, 255, 255, 0.25);
        }

        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%);
            color: white;
            position: fixed;
            top: 70px;
            left: 0;
            bottom: 0;
            padding-top: 20px;
            box-shadow: 3px 0 10px rgba(0, 0, 0, 0.1);
            overflow-y: auto;
            z-index: 900;
        }

        .sidebar ul {
            list-style: none;
            padding: 0;
        }

        .sidebar li {
            margin-bottom: 5px;
            padding: 0 15px;
        }

        .sidebar a {
            color: #ecf0f1;
            text-decoration: none;
            display: flex;
            align-items: center;
            padding: 12px 15px;
            border-radius: 6px;
            transition: all 0.3s ease;
            gap: 12px;
        }

        .sidebar a:hover {
            background: rgba(255, 255, 255, 0.1);
        }

        .sidebar a.active {
            background: #3498db;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .sidebar img {
            width: 20px;
            height: 20px;
            opacity: 0.9;
        }

        /* Main Content */
        .content {
            padding: 25px;
            min-height: calc(100vh - 70px);
        }

        /* Dashboard Cards */
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
            transition: transform 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            background: #e3f2fd;
            color: #3498db;
            font-size: 1.5rem;
        }

        .card-content h3 {
            margin: 0 0 5px 0;
            font-size: 1rem;
            color: #7f8c8d;
        }

        .card-value {
            margin: 0;
            font-size: 1.8rem;
            font-weight: 700;
            color: #2c3e50;
        }

        .card-info {
            margin: 5px 0 0 0;
            font-size: 0.9rem;
            color: #95a5a6;
        }

        /* Sections */
        .dashboard-section {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            margin-bottom: 25px;
        }

        .dashboard-section h2 {
            color: #2c3e50;
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }

        /* Tables */
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
        }

        table th {
            background-color: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: #495057;
            border-bottom: 2px solid #e9ecef;
        }

        table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }

        table tr:hover {
            background-color: #f8f9fa;
        }

        /* Status badges */
        .status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .status.paid {
            background: #eafaf1;
            color: #27ae60;
        }

        .status.pending {
            background: #fef5e7;
            color: #e67e22;
        }

        .status.partial {
            background: #e8f4fc;
            color: #2980b9;
        }

        /* Buttons and Links */
        .view-all {
            text-align: center;
            margin-top: 15px;
        }

        .view-all a {
            color: #3498db;
            text-decoration: none;
            font-weight: 600;
        }

        .view-all a:hover {
            text-decoration: underline;
        }

        .action-buttons {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 20px;
        }

        .action-btn {
            background: #f8f9fa;
            border: 1px solid #e9ecef;
            border-radius: 8px;
            padding: 15px;
            text-align: center;
            text-decoration: none;
            color: #2c3e50;
            transition: all 0.3s;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .action-btn:hover {
            background: #3498db;
            color: white;
            transform: translateY(-3px);
        }

        .action-btn img {
            width: 40px;
            height: 40px;
            margin-bottom: 10px;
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

        .stock-warning {
            color: #e74c3c;
            font-weight: 600;
        }

        /* Footer */
        .dashboard-footer {
            background: #2c3e50;
            color: #ecf0f1;
            text-align: center;
            padding: 15px;
            font-size: 0.9rem;
            margin-top: 30px;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            body {
                padding-left: 70px;
            }

            .sidebar {
                width: 70px;
            }

            .sidebar a span {
                display: none;
            }
        }

        @media (max-width: 768px) {
            body {
                padding-left: 0;
                padding-top: 120px;
            }

            .dashboard-header {
                flex-direction: column;
                height: auto;
                padding: 15px;
                position: fixed;
                top: 0;
                height: 120px;
            }

            .header-left, .header-right {
                width: 100%;
                justify-content: center;
                text-align: center;
            }

            .header-right {
                margin-top: 10px;
            }

            .sidebar {
                width: 100%;
                top: 120px;
                height: auto;
                bottom: auto;
            }

            .sidebar ul {
                display: flex;
                overflow-x: auto;
                padding: 10px 5px;
            }

            .sidebar li {
                margin-bottom: 0;
                flex-shrink: 0;
                padding: 0 5px;
            }

            .sidebar a {
                padding: 8px 10px;
                flex-direction: column;
                gap: 5px;
                font-size: 0.7rem;
            }

            .dashboard-cards {
                grid-template-columns: 1fr;
            }

            .action-buttons {
                grid-template-columns: 1fr;
            }
        }
    </style>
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
                    <i class="fas fa-sign-out-alt"></i>
                    Logout
                </button>
            </form>
        </div>
    </header>

    <!-- Sidebar -->
    <nav class="sidebar">
        <ul>
            <li>
                <a href="${pageContext.request.contextPath}/home" class="active">
                    <i class="fas fa-th-large"></i>
                    <span>Dashboard</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/customers">
                    <i class="fas fa-users"></i>
                    <span>Customers</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/items">
                    <i class="fas fa-box"></i>
                    <span>Inventory</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/bills?action=create">
                    <i class="fas fa-receipt"></i>
                    <span>Create Bill</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/bills">
                    <i class="fas fa-history"></i>
                    <span>Transactions</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/reports/sales">
                    <i class="fas fa-chart-bar"></i>
                    <span>Reports</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/help">
                    <i class="fas fa-question-circle"></i>
                    <span>Help & Support</span>
                </a>
            </li>
        </ul>
    </nav>

    <!-- Main Content -->
    <main class="content">
        <!-- Dashboard Cards -->
        <div class="dashboard-cards">
            <!-- Today's Sales Card -->
            <div class="card">
                <div class="card-icon">
                    <i class="fas fa-money-bill-wave"></i>
                </div>
                <div class="card-content">
                    <h3>Today's Sales</h3>
                    <p class="card-value">LKR ${todaySales}</p>
                    <p class="card-info">${todayBillsCount} transactions</p>
                </div>
            </div>

            <!-- Pending Bills Card -->
            <div class="card">
                <div class="card-icon">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="card-content">
                    <h3>Pending Bills</h3>
                    <p class="card-value">${pendingBillsCount}</p>
                    <p class="card-info">LKR ${pendingAmount}</p>
                </div>
            </div>

            <!-- Low Stock Items Card -->
            <div class="card">
                <div class="card-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="card-content">
                    <h3>Low Stock Items</h3>
                    <p class="card-value">${lowStockCount}</p>
                    <p class="card-info">Need attention</p>
                </div>
            </div>

            <!-- Total Customers Card -->
            <div class="card">
                <div class="card-icon">
                    <i class="fas fa-users"></i>
                </div>
                <div class="card-content">
                    <h3>Total Customers</h3>
                    <p class="card-value">${customerCount}</p>
                    <p class="card-info">Active accounts</p>
                </div>
            </div>
        </div>

        <!-- Recent Transactions -->
        <div class="dashboard-section">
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
        <div class="dashboard-section">
            <h2>Quick Actions</h2>
            <div class="action-buttons">
                <a href="${pageContext.request.contextPath}/customers/add" class="action-btn">
                    <i class="fas fa-user-plus fa-2x"></i>
                    Add Customer
                </a>
                <a href="${pageContext.request.contextPath}/items/add" class="action-btn">
                    <i class="fas fa-cube fa-2x"></i>
                    Add Item
                </a>
                <a href="${pageContext.request.contextPath}/bills?action=create" class="action-btn">
                    <i class="fas fa-receipt fa-2x"></i>
                    Create New Bill
                </a>
                <a href="${pageContext.request.contextPath}/reports/sales" class="action-btn">
                    <i class="fas fa-chart-line fa-2x"></i>
                    Generate Sales Report
                </a>
            </div>
        </div>

        <!-- Low Stock Alert -->
        <c:if test="${not empty lowStockItems}">
            <div class="dashboard-section">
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

    <!-- Footer -->
    <footer class="dashboard-footer">
        <p>Pahana Edu Billing System &copy; 2025 | Cardiff Metropolitan University - CIS6003 Advanced Programming</p>
        <p>Module Leader: priyanga@icbteampus.edu.lk | Academic Year: 2024-25 | Semester: 1</p>
    </footer>
</body>
</html>