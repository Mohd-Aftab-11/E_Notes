<%@page import="msg.Message"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Login | eNotes</title>

        <!-- Favicon -->
        <link href="img/favicon.ico" rel="icon">
        <!--CSS File-->
        <link href="CSS/styles.css" rel="stylesheet" type="text/css"/>
        <!-- Bootstrap 4 -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
        <!-- Font Awesome 6 -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Open+Sans:wght@300;400;600&display=swap" rel="stylesheet">
        
        <style>
            :root {
                --primary-color: #4361ee;
                --secondary-color: #3a0ca3;
                --accent-color: #4cc9f0;
                --success-color: #06d6a0;
                --warning-color: #ffd166;
                --danger-color: #ef476f;
                --gradient-primary: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%);
                --gradient-secondary: linear-gradient(135deg, #3a0ca3 0%, #7209b7 100%);
                --shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                --shadow-hover: 0 15px 40px rgba(0, 0, 0, 0.15);
                --transition: all 0.3s ease;
            }
            
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            
            body {
                font-family: 'Open Sans', sans-serif;
                color: #333;
                line-height: 1.6;
                background: linear-gradient(135deg, #f5f7ff 0%, #eef1ff 100%);
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }
            
            h1, h2, h3, h4, h5, h6 {
                font-family: 'Poppins', sans-serif;
                font-weight: 600;
            }
            
            /* Login Section */
            .login-section {
                flex: 1;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 40px 20px;
                min-height: calc(100vh - 200px);
                position: relative;
                overflow: hidden;
            }
            
            .login-section::before {
                content: '';
                position: absolute;
                top: -50%;
                right: -50%;
                width: 100%;
                height: 100%;
                background: radial-gradient(circle at 30% 30%, rgba(67, 97, 238, 0.05) 0%, transparent 50%);
                z-index: -1;
            }
            
            /* Login Container */
            .login-container {
                width: 100%;
                max-width: 450px;
                margin: 0 auto;
            }
            
            /* Login Card */
            .login-card {
                background: white;
                border-radius: 20px;
                box-shadow: var(--shadow);
                overflow: hidden;
                transition: var(--transition);
                border: none;
            }
            
            .login-card:hover {
                box-shadow: var(--shadow-hover);
                transform: translateY(-5px);
            }
            
            /* Card Header */
            .login-header {
                background: var(--gradient-primary);
                color: white;
                padding: 40px 30px;
                text-align: center;
                position: relative;
                overflow: hidden;
            }
            
            .login-header::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: linear-gradient(45deg, transparent 30%, rgba(255, 255, 255, 0.1) 50%, transparent 70%);
                animation: shimmer 3s infinite;
            }
            
            @keyframes shimmer {
                0% { transform: translateX(-100%); }
                100% { transform: translateX(100%); }
            }
            
            .login-icon {
                font-size: 3.5rem;
                margin-bottom: 20px;
                display: inline-block;
                background: rgba(255, 255, 255, 0.2);
                width: 90px;
                height: 90px;
                line-height: 90px;
                border-radius: 50%;
                animation: pulse 2s infinite;
            }
            
            @keyframes pulse {
                0% { transform: scale(1); }
                50% { transform: scale(1.05); }
                100% { transform: scale(1); }
            }
            
            .login-title {
                font-size: 1.8rem;
                font-weight: 700;
                margin-bottom: 8px;
            }
            
            .login-subtitle {
                font-size: 0.95rem;
                opacity: 0.9;
                max-width: 300px;
                margin: 0 auto;
            }
            
            /* Card Body */
            .login-body {
                padding: 40px;
            }
            
            /* Alert Styling */
            .alert-container {
                margin-bottom: 25px;
                animation: slideDown 0.5s ease;
            }
            
            @keyframes slideDown {
                from { opacity: 0; transform: translateY(-20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            
            .custom-alert {
                border-radius: 12px;
                border: none;
                padding: 15px 20px;
                font-weight: 500;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
                display: flex;
                align-items: center;
                gap: 12px;
            }
            
            .custom-alert i {
                font-size: 1.2rem;
            }
            
            .alert-success {
                background: linear-gradient(135deg, rgba(6, 214, 160, 0.1) 0%, rgba(6, 214, 160, 0.05) 100%);
                color: var(--success-color);
                border-left: 4px solid var(--success-color);
            }
            
            .alert-danger {
                background: linear-gradient(135deg, rgba(239, 71, 111, 0.1) 0%, rgba(239, 71, 111, 0.05) 100%);
                color: var(--danger-color);
                border-left: 4px solid var(--danger-color);
            }
            
            .alert-warning {
                background: linear-gradient(135deg, rgba(255, 209, 102, 0.1) 0%, rgba(255, 209, 102, 0.05) 100%);
                color: var(--warning-color);
                border-left: 4px solid var(--warning-color);
            }
            
            .alert-info {
                background: linear-gradient(135deg, rgba(76, 201, 240, 0.1) 0%, rgba(76, 201, 240, 0.05) 100%);
                color: var(--accent-color);
                border-left: 4px solid var(--accent-color);
            }
            
            /* Form Styles */
            .form-group-enhanced {
                margin-bottom: 25px;
                position: relative;
            }
            
            .form-group-enhanced label {
                display: flex;
                align-items: center;
                margin-bottom: 8px;
                font-weight: 600;
                color: var(--secondary-color);
                font-size: 0.95rem;
            }
            
            .form-group-enhanced label i {
                margin-right: 8px;
                color: var(--primary-color);
            }
            
            .form-control-enhanced {
                border: 2px solid #e0e0e0;
                border-radius: 12px;
                padding: 14px 16px;
                font-size: 1rem;
                transition: var(--transition);
                background: #f8f9ff;
                width: 100%;
            }
            
            .form-control-enhanced:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.1);
                background: white;
                outline: none;
            }
            
            .form-control-enhanced:hover {
                border-color: #bdbdbd;
            }
            
            .input-icon {
                position: absolute;
                right: 15px;
                top: 50%;
                transform: translateY(-50%);
                color: #6c757d;
                transition: var(--transition);
            }
            
            .form-control-enhanced:focus + .input-icon {
                color: var(--primary-color);
            }
            
            .form-text {
                font-size: 0.85rem;
                color: #6c757d;
                margin-top: 6px;
                display: flex;
                align-items: center;
                gap: 6px;
            }
            
            /* Password Toggle */
            .password-toggle {
                position: absolute;
                right: 15px;
                top: 50%;
                transform: translateY(-50%);
                background: none;
                border: none;
                color: #6c757d;
                cursor: pointer;
                transition: var(--transition);
                z-index: 2;
            }
            
            .password-toggle:hover {
                color: var(--primary-color);
            }
            
            /* Submit Button */
            .btn-login {
                background: var(--gradient-primary);
                color: white;
                border: none;
                padding: 16px;
                border-radius: 12px;
                font-weight: 600;
                font-size: 1rem;
                transition: var(--transition);
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 10px;
                width: 100%;
                margin-top: 10px;
                cursor: pointer;
            }
            
            .btn-login:hover {
                background: var(--gradient-secondary);
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(67, 97, 238, 0.3);
                color: white;
            }
            
            .btn-login:active {
                transform: translateY(-1px);
            }
            
            /* Footer */
            .login-footer {
                text-align: center;
                margin-top: 25px;
                padding-top: 20px;
                border-top: 1px solid #f0f0f0;
                color: #6c757d;
                font-size: 0.9rem;
            }
            
            .login-footer a {
                color: var(--primary-color);
                text-decoration: none;
                font-weight: 600;
                transition: var(--transition);
            }
            
            .login-footer a:hover {
                color: var(--secondary-color);
                text-decoration: underline;
            }
            
            /* ========== RESPONSIVE BREAKPOINTS ========== */
            
            /* Tablet (768px - 991px) */
            @media (max-width: 991px) {
                .login-section {
                    padding: 30px 15px;
                    min-height: calc(100vh - 180px);
                }
                
                .login-header {
                    padding: 35px 25px;
                }
                
                .login-icon {
                    font-size: 3rem;
                    width: 80px;
                    height: 80px;
                    line-height: 80px;
                }
                
                .login-title {
                    font-size: 1.6rem;
                }
                
                .login-body {
                    padding: 35px;
                }
                
                .form-control-enhanced {
                    padding: 13px 15px;
                }
            }
            
            /* Mobile (576px - 767px) */
            @media (max-width: 767px) {
                .login-section {
                    padding: 25px 15px;
                    min-height: calc(100vh - 160px);
                }
                
                .login-header {
                    padding: 30px 20px;
                }
                
                .login-icon {
                    font-size: 2.5rem;
                    width: 70px;
                    height: 70px;
                    line-height: 70px;
                }
                
                .login-title {
                    font-size: 1.4rem;
                }
                
                .login-subtitle {
                    font-size: 0.9rem;
                }
                
                .login-body {
                    padding: 30px;
                }
                
                .form-group-enhanced {
                    margin-bottom: 20px;
                }
                
                .form-control-enhanced {
                    padding: 12px 14px;
                    font-size: 0.95rem;
                }
                
                .btn-login {
                    padding: 14px;
                    font-size: 0.95rem;
                }
                
                .custom-alert {
                    padding: 12px 16px;
                    font-size: 0.9rem;
                }
            }
            
            /* Small Mobile (< 576px) */
            @media (max-width: 575px) {
                body {
                    padding-top: 0;
                }
                
                .login-section {
                    padding: 20px 12px;
                    min-height: calc(100vh - 140px);
                }
                
                .login-header {
                    padding: 25px 15px;
                }
                
                .login-icon {
                    font-size: 2rem;
                    width: 60px;
                    height: 60px;
                    line-height: 60px;
                }
                
                .login-title {
                    font-size: 1.3rem;
                }
                
                .login-subtitle {
                    font-size: 0.85rem;
                }
                
                .login-body {
                    padding: 25px 20px;
                }
                
                .form-group-enhanced label {
                    font-size: 0.9rem;
                }
                
                .form-control-enhanced {
                    padding: 11px 12px;
                    font-size: 0.9rem;
                    border-radius: 10px;
                }
                
                .btn-login {
                    padding: 13px;
                    font-size: 0.9rem;
                    border-radius: 10px;
                }
                
                .login-footer {
                    font-size: 0.85rem;
                    margin-top: 20px;
                    padding-top: 15px;
                }
            }
            
            /* Extra Small Mobile (< 400px) */
            @media (max-width: 399px) {
                .login-header {
                    padding: 20px 12px;
                }
                
                .login-icon {
                    font-size: 1.8rem;
                    width: 55px;
                    height: 55px;
                    line-height: 55px;
                }
                
                .login-title {
                    font-size: 1.2rem;
                }
                
                .login-subtitle {
                    font-size: 0.8rem;
                }
                
                .login-body {
                    padding: 20px 15px;
                }
                
                .form-control-enhanced {
                    padding: 10px 12px;
                }
                
                .btn-login {
                    padding: 12px;
                }
                
                .custom-alert {
                    padding: 10px 14px;
                    font-size: 0.85rem;
                }
            }
        </style>
    </head>
    <body>

        <!-- Login Section -->
        <section class="login-section">
            <div class="login-container">
                <div class="login-card">
                    <!-- Card Header -->
                    <div class="login-header">
                        <div class="login-icon">
                            <i class="fas fa-user-shield"></i>
                        </div>
                        <h2 class="login-title">Admin Login</h2>
                        <p class="login-subtitle">Access the admin dashboard to manage the platform</p>
                    </div>
                    
                    <!-- Card Body -->
                    <div class="login-body">
                        <!-- Alert Messages -->
                        <div class="alert-container">
                            <%
                                Message m = (Message) session.getAttribute("msg");
                                if (m != null) {
                                    String alertClass = m.getCssclass();
                                    String alertIcon = "fa-info-circle";
                                    
                                    if (alertClass.contains("success")) {
                                        alertIcon = "fa-check-circle";
                                    } else if (alertClass.contains("danger")) {
                                        alertIcon = "fa-exclamation-circle";
                                    } else if (alertClass.contains("warning")) {
                                        alertIcon = "fa-exclamation-triangle";
                                    }
                            %>
                            <div class="custom-alert <%= m.getCssclass() %>">
                                <i class="fas <%= alertIcon %>"></i>
                                <span><%= m.getContent() %></span>
                            </div>
                            <%
                                    session.removeAttribute("msg");
                                }
                            %>
                        </div>
                        
                        <!-- Login Form -->
                        <form id="loginForm" action="Admin_Login" method="POST">
                            <!-- Email Input -->
                            <div class="form-group-enhanced">
                                <label for="emailInput">
                                    <i class="fas fa-envelope"></i> Email Address
                                </label>
                                <div class="input-group">
                                    <input name="email" required type="email" class="form-control-enhanced" 
                                           id="emailInput" placeholder="Enter your admin email">
                                    <i class="fas fa-envelope input-icon"></i>
                                </div>
                                <small class="form-text">
                                    <i class="fas fa-lock"></i> Secure admin access only
                                </small>
                            </div>
                            
                            <!-- Password Input -->
                            <div class="form-group-enhanced">
                                <label for="passwordInput">
                                    <i class="fas fa-lock"></i> Password
                                </label>
                                <div class="input-group" style="position: relative;">
                                    <input name="pswd" required type="password" class="form-control-enhanced" 
                                           id="passwordInput" placeholder="Enter your password">
                                    <button type="button" class="password-toggle" id="togglePassword">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                                <small class="form-text">
                                    <i class="fas fa-key"></i> Keep your password confidential
                                </small>
                            </div>
                            
                            <!-- Submit Button -->
                            <button type="submit" class="btn-login" id="submitBtn">
                                <i class="fas fa-sign-in-alt"></i> Login to Dashboard
                            </button>
                        </form>
                        
                        <!-- Footer Note -->
                        <div class="login-footer">
                            <p>
                                <i class="fas fa-shield-alt mr-1"></i> 
                                For authorized personnel only. Unauthorized access is prohibited.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <%@include file="AdminFooter.jsp" %>
    
        <!-- JavaScript -->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
        
        <script>
            $(document).ready(function() {
                // Password toggle functionality
                $('#togglePassword').on('click', function() {
                    const passwordInput = $('#passwordInput');
                    const type = passwordInput.attr('type') === 'password' ? 'text' : 'password';
                    passwordInput.attr('type', type);
                    
                    // Toggle eye icon
                    $(this).find('i').toggleClass('fa-eye fa-eye-slash');
                });
                
                // Form validation and submission
                $('#loginForm').on('submit', function(e) {
                    const email = $('#emailInput').val().trim();
                    const password = $('#passwordInput').val().trim();
                    
                    // Basic validation
                    if (!email || !password) {
                        e.preventDefault();
                        showAlert('Please fill in all required fields', 'warning');
                        return false;
                    }
                    
                    // Email validation
                    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailRegex.test(email)) {
                        e.preventDefault();
                        showAlert('Please enter a valid email address', 'warning');
                        $('#emailInput').focus();
                        return false;
                    }
                    
                    // Show loading state
                    $('#submitBtn').html('<i class="fas fa-spinner fa-spin mr-2"></i> Authenticating...');
                    $('#submitBtn').prop('disabled', true);
                });
                
                // Input focus effects
                $('.form-control-enhanced').on('focus', function() {
                    $(this).parent().find('label').css('color', 'var(--primary-color)');
                    $(this).parent().find('label i').css('color', 'var(--primary-color)');
                });
                
                $('.form-control-enhanced').on('blur', function() {
                    $(this).parent().find('label').css('color', '');
                    $(this).parent().find('label i').css('color', '');
                });
                
                // Button hover effects
                $('.btn-login').hover(
                    function() {
                        $(this).css('transform', 'translateY(-3px)');
                    },
                    function() {
                        if (!$(this).prop('disabled')) {
                            $(this).css('transform', 'translateY(0)');
                        }
                    }
                );
                
                // Card hover effect
                $('.login-card').hover(
                    function() {
                        $(this).css('transform', 'translateY(-5px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Helper function to show alerts (for validation)
                function showAlert(message, type = 'info') {
                    // Remove existing alerts
                    $('.custom-alert').remove();
                    
                    const alertIcon = type === 'warning' ? 'fa-exclamation-triangle' : 
                                     type === 'success' ? 'fa-check-circle' : 
                                     type === 'danger' ? 'fa-exclamation-circle' : 'fa-info-circle';
                    
                    const alertClass = type === 'warning' ? 'alert-warning' : 
                                      type === 'success' ? 'alert-success' : 
                                      type === 'danger' ? 'alert-danger' : 'alert-info';
                    
                    const alertHtml = `
                        <div class="custom-alert ${alertClass}">
                            <i class="fas ${alertIcon}"></i>
                            <span>${message}</span>
                        </div>
                    `;
                    
                    $('.alert-container').html(alertHtml);
                    
                    // Auto dismiss after 5 seconds
                    setTimeout(() => {
                        $('.custom-alert').fadeOut(300, function() {
                            $(this).remove();
                        });
                    }, 5000);
                }
                
                // Enter key submits form
                $('.form-control-enhanced').on('keypress', function(e) {
                    if (e.which === 13) { // Enter key
                        $('#loginForm').submit();
                    }
                });
                
                // Auto focus email field on page load
                setTimeout(() => {
                    $('#emailInput').focus();
                }, 500);
            });
        </script>
    </body>
</html>