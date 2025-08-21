<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pahana Edu Footer</title>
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
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            padding-bottom: 80px; /* Space for fixed footer */
        }

        .dashboard-footer {
            background: linear-gradient(135deg, #2c3e50 0%, #4a6580 100%);
            color: white;
            text-align: center;
            padding: 5px;
            margin-top: auto;
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            z-index: 1000;
            box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
        }

        .dashboard-footer p {
            margin: 5px 0;
            font-size: 0.9rem;
        }

        .dashboard-footer p:first-child {
            font-weight: 600;
            margin-bottom: 8px;
        }

        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 10px;
        }

        .footer-links a {
            color: #ecf0f1;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: color 0.3s;
        }

        .footer-links a:hover {
            color: #3498db;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .dashboard-footer {
                padding: 15px;
            }

            .dashboard-footer p {
                font-size: 0.8rem;
            }

            .footer-links {
                flex-wrap: wrap;
                gap: 10px;
            }
        }

        /* Sample content to demonstrate footer position */
        .sample-content {
            padding: 30px;
            max-width: 1200px;
            margin: 0 auto;
            flex: 1;
        }

        .sample-content h1 {
            color: #2c3e50;
            margin-bottom: 20px;
        }

        .sample-content p {
            margin-bottom: 15px;
            line-height: 1.6;
        }
    </style>
</head>
<body>
    <!-- Fixed Footer -->
    <footer class="dashboard-footer">
        <div class="footer-content">
            <p>Pahana Edu Billing System &copy; 2025 | Cardiff Metropolitan University - CIS6003 Advanced Programming</p>

        </div>
    </footer>
</body>
</html>