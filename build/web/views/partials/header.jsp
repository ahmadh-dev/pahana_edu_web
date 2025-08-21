<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pahana Edu Billing System</title>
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
            padding-top: 70px; /* Offset for fixed header */
            padding-left: 250px; /* Offset for fixed sidebar */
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
        .main-content {
            padding: 25px;
            min-height: calc(100vh - 70px);
        }

        /* Sample Content Styles */
        .content-section {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            margin-bottom: 25px;
        }

        .content-header {
            margin-bottom: 25px;
        }

        .content-header h2 {
            color: #2c3e50;
            font-size: 1.8rem;
            font-weight: 600;
            margin-bottom: 10px;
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

            .sidebar a i {
                font-size: 1.2rem;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="dashboard-header">
        <div class="header-left">
            <img src="https://cdn-icons-png.flaticon.com/512/2910/2910736.png" alt="Pahana Edu Logo" class="logo">
            <h1>Pahana Edu Billing System</h1>
        </div>
        <div class="header-right">
            <div class="user-info">
                <span class="username">John Doe</span>
                <span class="role">(Administrator)</span>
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
                <a href="${pageContext.request.contextPath}/reports?type=sales">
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

    <script>
        // Simple JavaScript to handle active state in sidebar
        document.addEventListener('DOMContentLoaded', function() {
            const currentPage = window.location.pathname;
            const navLinks = document.querySelectorAll('.sidebar a');

            navLinks.forEach(link => {
                const linkPath = link.getAttribute('href');
                if (currentPage.includes(linkPath) && linkPath !== '/') {
                    link.classList.add('active');
                }
            });
        });
    </script>
</body>
</html>