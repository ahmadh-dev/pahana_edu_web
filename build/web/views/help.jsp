<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Help & Support | Pahana Edu Billing System</title>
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
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }
        
        .page-title {
            color: #2c3e50;
            margin: 0;
        }
        
        .help-section {
            margin-bottom: 40px;
        }
        
        .section-title {
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }
        
        .faq-item {
            margin-bottom: 20px;
            border: 1px solid #e9ecef;
            border-radius: 8px;
            overflow: hidden;
        }
        
        .faq-question {
            background: #f8f9fa;
            padding: 15px 20px;
            margin: 0;
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-weight: 600;
        }
        
        .faq-answer {
            padding: 20px;
            background: white;
            border-top: 1px solid #e9ecef;
        }
        
        .contact-info {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }
        
        .contact-card {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
        }
        
        .contact-icon {
            font-size: 2rem;
            margin-bottom: 15px;
            color: #3498db;
        }
        
        .contact-title {
            font-weight: 600;
            margin-bottom: 10px;
            color: #2c3e50;
        }
        
        .video-tutorials {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }
        
        .video-card {
            border: 1px solid #e9ecef;
            border-radius: 8px;
            overflow: hidden;
        }
        
        .video-placeholder {
            height: 150px;
            background: #e9ecef;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #6c757d;
        }
        
        .video-info {
            padding: 15px;
        }
        
        .video-title {
            font-weight: 600;
            margin-bottom: 10px;
            color: #2c3e50;
        }
    </style>
</head>
<body>
    <jsp:include page="partials/header.jsp" />
    
    <div class="container">
        <div class="page-header">
            <h1 class="page-title">Help & Support</h1>
        </div>
        
        <div class="help-section">
            <h2 class="section-title">Frequently Asked Questions</h2>
            
            <div class="faq-item">
                <div class="faq-question">
                    How do I create a new bill?
                    <span>+</span>
                </div>
                <div class="faq-answer">
                    To create a new bill, navigate to the "Create Bill" section from the sidebar. Select a customer, add items to the bill, set discount and tax rates, and click "Create Bill" to finalize.
                </div>
            </div>
            
            <div class="faq-item">
                <div class="faq-question">
                    How can I add a new customer?
                    <span>+</span>
                </div>
                <div class="faq-answer">
                    Go to the "Customers" section and click "Add New Customer". Fill in the required information including account number, name, address, and telephone number.
                </div>
            </div>
            
            <div class="faq-item">
                <div class="faq-question">
                    How do I update item stock?
                    <span>+</span>
                </div>
                <div class="faq-answer">
                    Navigate to the "Inventory" section, find the item you want to update, and click the "Edit" button. You can then modify the stock quantity and save your changes.
                </div>
            </div>
        </div>
        
        <div class="help-section">
            <h2 class="section-title">Contact Support</h2>
            
            <div class="contact-info">
                <div class="contact-card">
                    <div class="contact-icon">📧</div>
                    <div class="contact-title">Email Support</div>
                    <p>support@pahanaedu.lk</p>
                    <p>Response within 24 hours</p>
                </div>
                
                <div class="contact-card">
                    <div class="contact-icon">📞</div>
                    <div class="contact-title">Phone Support</div>
                    <p>+94 11 234 5678</p>
                    <p>Mon-Fri, 9AM-5PM</p>
                </div>
                
                <div class="contact-card">
                    <div class="contact-icon">👨‍💼</div>
                    <div class="contact-title">Module Leader</div>
                    <p>priyanga@icbteampus.edu.lk</p>
                    <p>Cardiff Metropolitan University</p>
                </div>
                
                <div class="contact-card">
                    <div class="contact-icon">📚</div>
                    <div class="contact-title">Documentation</div>
                    <p>User Manual & Guides</p>
                    <p>System Documentation</p>
                </div>
            </div>
        </div>
        
        <div class="help-section">
            <h2 class="section-title">Video Tutorials</h2>
            
            <div class="video-tutorials">
                <div class="video-card">
                    <div class="video-placeholder">Video Placeholder</div>
                    <div class="video-info">
                        <div class="video-title">Creating and Managing Bills</div>
                        <p>Learn how to create, edit, and manage customer bills</p>
                    </div>
                </div>
                
                <div class="video-card">
                    <div class="video-placeholder">Video Placeholder</div>
                    <div class="video-info">
                        <div class="video-title">Customer Management</div>
                        <p>How to add, edit, and manage customer accounts</p>
                    </div>
                </div>
                
                <div class="video-card">
                    <div class="video-placeholder">Video Placeholder</div>
                    <div class="video-info">
                        <div class="video-title">Inventory Management</div>
                        <p>Managing your product inventory and stock levels</p>
                    </div>
                </div>
                
                <div class="video-card">
                    <div class="video-placeholder">Video Placeholder</div>
                    <div class="video-info">
                        <div class="video-title">Generating Reports</div>
                        <p>How to generate and interpret sales and inventory reports</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <jsp:include page="partials/footer.jsp" />
    
    <script>
        // Simple FAQ toggle functionality
        document.querySelectorAll('.faq-question').forEach(question => {
            question.addEventListener('click', function() {
                const answer = this.nextElementSibling;
                const isVisible = answer.style.display === 'block';
                
                answer.style.display = isVisible ? 'none' : 'block';
                this.querySelector('span').textContent = isVisible ? '+' : '-';
            });
        });
        
        // Initially hide all answers
        document.querySelectorAll('.faq-answer').forEach(answer => {
            answer.style.display = 'none';
        });
    </script>
</body>
</html>