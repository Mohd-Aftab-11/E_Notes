<%@page import="msg.Message"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login - eNotes</title>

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
                --light-color: #f8f9fa;
                --dark-color: #212529;
                --gradient-primary: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%);
                --gradient-secondary: linear-gradient(135deg, #3a0ca3 0%, #7209b7 100%);
                --gradient-light: linear-gradient(135deg, #f8f9ff 0%, #f0f4ff 100%);
                --shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                --transition: all 0.3s ease;
            }
            
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            
            body {
                font-family: 'Open Sans', sans-serif;
                color: var(--dark-color);
                line-height: 1.6;
                overflow-x: hidden;
                background: var(--gradient-light);
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }
            
            h1, h2, h3, h4, h5, h6 {
                font-family: 'Poppins', sans-serif;
                font-weight: 600;
            }
            
            /* Login Hero Section */
            .login-hero {
                flex: 1;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 40px 20px;
                min-height: calc(100vh - 160px);
                position: relative;
                overflow: hidden;
            }
            
            .login-hero::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: var(--gradient-primary);
                clip-path: polygon(0 0, 100% 0, 100% 30%, 0 70%);
                opacity: 0.1;
                z-index: 1;
            }
            
            .login-hero::after {
                content: '';
                position: absolute;
                bottom: 0;
                right: 0;
                width: 100%;
                height: 100%;
                background: var(--gradient-secondary);
                clip-path: polygon(0 70%, 100% 30%, 100% 100%, 0 100%);
                opacity: 0.05;
                z-index: 1;
            }
            
            /* Login Container */
            .login-container {
                position: relative;
                z-index: 2;
                width: 100%;
                max-width: 1200px;
                margin: 0 auto;
            }
            
            /* Login Card */
            .login-card {
                background: white;
                border-radius: 20px;
                box-shadow: var(--shadow);
                overflow: hidden;
                display: flex;
                min-height: 600px;
                transition: var(--transition);
            }
            
            .login-card:hover {
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
                transform: translateY(-5px);
            }
            
            /* Left Panel - Welcome Section */
            .login-left-panel {
                flex: 1;
                background: var(--gradient-primary);
                color: white;
                padding: 60px 40px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                position: relative;
                overflow: hidden;
            }
            
            .login-left-panel::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-image: 
                    radial-gradient(circle at 20% 30%, rgba(255, 255, 255, 0.1) 0%, transparent 20%),
                    radial-gradient(circle at 80% 70%, rgba(255, 255, 255, 0.05) 0%, transparent 20%);
            }
            
            .welcome-content {
                position: relative;
                z-index: 2;
                text-align: center;
            }
            
            .welcome-icon {
                font-size: 4rem;
                margin-bottom: 30px;
                color: rgba(255, 255, 255, 0.9);
                animation: float 3s ease-in-out infinite;
            }
            
            @keyframes float {
                0%, 100% { transform: translateY(0); }
                50% { transform: translateY(-10px); }
            }
            
            .welcome-content h1 {
                font-size: 2.5rem;
                font-weight: 700;
                margin-bottom: 20px;
                color: white;
            }
            
            .welcome-content p {
                font-size: 1.1rem;
                opacity: 0.9;
                line-height: 1.7;
                margin-bottom: 30px;
            }
            
            .features-list {
                list-style: none;
                padding: 0;
                text-align: left;
                margin: 30px 0;
            }
            
            .features-list li {
                margin-bottom: 15px;
                display: flex;
                align-items: center;
            }
            
            .features-list i {
                color: var(--accent-color);
                margin-right: 15px;
                font-size: 1.2rem;
                width: 25px;
            }
            
            /* Right Panel - Login Form */
            .login-right-panel {
                flex: 1;
                padding: 60px 50px;
                display: flex;
                flex-direction: column;
                justify-content: center;
            }
            
            .login-header {
                text-align: center;
                margin-bottom: 40px;
            }
            
            .login-icon {
                width: 80px;
                height: 80px;
                background: rgba(67, 97, 238, 0.1);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 20px;
                color: var(--primary-color);
                font-size: 2rem;
            }
            
            .login-header h2 {
                font-size: 2rem;
                color: var(--secondary-color);
                margin-bottom: 10px;
            }
            
            .login-header p {
                color: #6c757d;
                font-size: 1rem;
            }
            
            /* Enhanced Form Styles */
            .form-group {
                margin-bottom: 25px;
                position: relative;
            }
            
            .form-label {
                display: block;
                margin-bottom: 8px;
                font-weight: 500;
                color: var(--dark-color);
                font-size: 0.95rem;
            }
            
            .form-label i {
                color: var(--primary-color);
                margin-right: 8px;
                width: 20px;
            }
            
            .form-control {
                border: 2px solid #e9ecef;
                border-radius: 10px;
                padding: 15px 45px 15px 20px;
                font-size: 1rem;
                transition: var(--transition);
                background: #f8f9fa;
                width: 100%;
            }
            
            .form-control:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 0.2rem rgba(67, 97, 238, 0.25);
                background: white;
            }
            
            .input-icon {
                position: absolute;
                right: 20px;
                top: 50%;
                transform: translateY(-50%);
                color: #6c757d;
                font-size: 1.1rem;
            }
            
            /* Password Toggle */
            .password-toggle {
                position: absolute;
                right: 45px;
                top: 50%;
                transform: translateY(-50%);
                color: #6c757d;
                cursor: pointer;
                font-size: 1.1rem;
                transition: var(--transition);
            }
            
            .password-toggle:hover {
                color: var(--primary-color);
            }
            
            /* Form Options */
            .form-options {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                flex-wrap: wrap;
                gap: 10px;
            }
            
            .remember-me {
                display: flex;
                align-items: center;
            }
            
            .remember-me input {
                margin-right: 8px;
            }
            
            .forgot-password {
                color: var(--primary-color);
                text-decoration: none;
                font-weight: 500;
                transition: var(--transition);
            }
            
            .forgot-password:hover {
                color: var(--secondary-color);
                text-decoration: underline;
            }
            
            /* Submit Button */
            .btn-login {
                background: var(--gradient-primary);
                color: white;
                border: none;
                padding: 15px 40px;
                border-radius: 50px;
                font-weight: 600;
                font-size: 1.1rem;
                transition: var(--transition);
                box-shadow: 0 5px 20px rgba(67, 97, 238, 0.3);
                display: block;
                width: 100%;
                margin: 20px 0;
                position: relative;
                overflow: hidden;
            }
            
            .btn-login:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 25px rgba(67, 97, 238, 0.4);
                color: white;
            }
            
            .btn-login:active {
                transform: translateY(-1px);
            }
            
            .btn-login::after {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
                transition: 0.5s;
            }
            
            .btn-login:hover::after {
                left: 100%;
            }
            
            /* Register Link */
            .register-link {
                text-align: center;
                margin-top: 30px;
                padding-top: 20px;
                border-top: 1px solid #e9ecef;
            }
            
            .register-link p {
                color: #6c757d;
                margin-bottom: 10px;
            }
            
            .btn-register {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                padding: 12px 30px;
                background: transparent;
                color: var(--primary-color);
                border: 2px solid var(--primary-color);
                border-radius: 50px;
                font-weight: 600;
                text-decoration: none;
                transition: var(--transition);
            }
            
            .btn-register:hover {
                background: var(--primary-color);
                color: white;
                transform: translateY(-3px);
                text-decoration: none;
            }
            
            /* Message Alert */
            .message-alert {
                position: fixed;
                top: 100px;
                right: 20px;
                z-index: 1000;
                min-width: 300px;
                max-width: 500px;
                animation: slideInRight 0.5s ease, fadeOut 0.5s ease 4.5s forwards;
            }
            
            @keyframes slideInRight {
                from {
                    transform: translateX(100%);
                    opacity: 0;
                }
                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }
            
            @keyframes fadeOut {
                from {
                    opacity: 1;
                }
                to {
                    opacity: 0;
                    visibility: hidden;
                }
            }
            
            /* Social Login */
            .social-login {
                margin-top: 30px;
                text-align: center;
            }
            
            .social-login p {
                color: #6c757d;
                margin-bottom: 15px;
                position: relative;
            }
            
            .social-login p::before,
            .social-login p::after {
                content: '';
                position: absolute;
                top: 50%;
                width: 30%;
                height: 1px;
                background: #e9ecef;
            }
            
            .social-login p::before {
                left: 0;
            }
            
            .social-login p::after {
                right: 0;
            }
            
            .social-icons {
                display: flex;
                justify-content: center;
                gap: 15px;
                margin-top: 20px;
            }
            
            .social-btn {
                width: 45px;
                height: 45px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-size: 1.2rem;
                transition: var(--transition);
                text-decoration: none;
            }
            
            .social-btn:hover {
                transform: translateY(-3px);
                text-decoration: none;
            }
            
            .social-btn.facebook {
                background: #3b5998;
            }
            
            .social-btn.google {
                background: #db4437;
            }
            
            .social-btn.twitter {
                background: #1da1f2;
            }
            
            /* ========== RESPONSIVE BREAKPOINTS ========== */
            
            @media (max-width: 992px) {
                .login-card {
                    flex-direction: column;
                    min-height: auto;
                }
                
                .login-left-panel,
                .login-right-panel {
                    padding: 40px 30px;
                }
                
                .welcome-content h1 {
                    font-size: 2rem;
                }
                
                .login-header h2 {
                    font-size: 1.8rem;
                }
            }
            
            @media (max-width: 768px) {
                .login-hero {
                    padding: 20px 15px;
                    min-height: auto;
                }
                
                .login-card {
                    border-radius: 15px;
                }
                
                .login-left-panel,
                .login-right-panel {
                    padding: 30px 25px;
                }
                
                .welcome-icon {
                    font-size: 3rem;
                }
                
                .welcome-content h1 {
                    font-size: 1.8rem;
                }
                
                .login-icon {
                    width: 70px;
                    height: 70px;
                    font-size: 1.8rem;
                }
                
                .login-header h2 {
                    font-size: 1.6rem;
                }
                
                .btn-login {
                    padding: 12px 30px;
                    font-size: 1rem;
                }
                
                .message-alert {
                    min-width: 250px;
                    max-width: 350px;
                    right: 10px;
                    top: 80px;
                }
            }
            
            @media (max-width: 576px) {
                .login-left-panel,
                .login-right-panel {
                    padding: 25px 20px;
                }
                
                .welcome-content h1 {
                    font-size: 1.6rem;
                }
                
                .welcome-content p {
                    font-size: 1rem;
                }
                
                .login-header h2 {
                    font-size: 1.4rem;
                }
                
                .form-control {
                    padding: 12px 40px 12px 15px;
                    font-size: 0.95rem;
                }
                
                .form-options {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 15px;
                }
                
                .btn-register {
                    padding: 10px 25px;
                    font-size: 0.9rem;
                }
                
                .social-login p::before,
                .social-login p::after {
                    width: 25%;
                }
            }
            
            @media (max-width: 400px) {
                .login-left-panel,
                .login-right-panel {
                    padding: 20px 15px;
                }
                
                .welcome-content h1 {
                    font-size: 1.4rem;
                }
                
                .login-header h2 {
                    font-size: 1.3rem;
                }
                
                .form-control {
                    padding: 10px 35px 10px 12px;
                }
                
                .message-alert {
                    min-width: 200px;
                    max-width: 300px;
                }
            }
            
            /* Animation for form elements */
            .form-group.animate-fade-in {
                animation: fadeInUp 0.6s ease forwards;
                opacity: 0;
            }
            
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
        </style>
    </head>
    <body>
        <!-- Navigation Bar -->
        <%@include file="Nav_Bar.jsp" %>

        <!-- Message Display (Floating) -->
        <%
            Message m = (Message) session.getAttribute("msg");
            if (m != null) {
        %>
        <div class="message-alert">
            <div class="alert <%= m.getCssclass() %> alert-dismissible fade show" role="alert">
                <div class="d-flex align-items-center">
                    <i class="<%= m.getCssclass().contains("alert-success") ? "fas fa-check-circle" : "fas fa-exclamation-circle" %> mr-2 fa-lg"></i>
                    <div>
                        <h6 class="mb-1"><%= m.getCssclass().contains("alert-success") ? "Success!" : "Error!" %></h6>
                        <p class="mb-0"><%= m.getContent() %></p>
                    </div>
                </div>
                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
        </div>
        <%
                session.removeAttribute("msg");
            }
        %>

        <!-- Login Section -->
        <section class="login-hero">
            <div class="login-container">
                <div class="login-card">
                    <!-- Left Panel - Welcome Section -->
                    <div class="login-left-panel">
                        <div class="welcome-content">
                            <div class="welcome-icon">
                                <i class="fas fa-book-open"></i>
                            </div>
                            <h1>Welcome Back to eNotes!</h1>
                            <p>Access thousands of study materials, interactive courses, and collaborative tools. Continue your learning journey with us.</p>
                            
                            <ul class="features-list">
                                <li><i class="fas fa-check-circle"></i> Access to premium study materials</li>
                                <li><i class="fas fa-check-circle"></i> Interactive learning experience</li>
                                <li><i class="fas fa-check-circle"></i> Progress tracking & analytics</li>
                                <li><i class="fas fa-check-circle"></i> 24/7 support available</li>
                                <li><i class="fas fa-check-circle"></i> Mobile-friendly platform</li>
                            </ul>
                            
                            <div class="mt-4">
                                <p class="mb-2">Don't have an account?</p>
                                <a href="User_login_Page.jsp" class="btn-register">
                                    <i class="fas fa-user-plus mr-2"></i>Create Account
                                </a>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Right Panel - Login Form -->
                    <div class="login-right-panel">
                        <div class="login-header">
                            <div class="login-icon">
                                <i class="fas fa-sign-in-alt"></i>
                            </div>
                            <h2>Sign In to Your Account</h2>
                            <p>Enter your credentials to access your dashboard</p>
                        </div>
                        
                        <form action="User_Login" method="POST" id="loginForm">
                            <div class="form-group animate-fade-in" style="animation-delay: 0.1s">
                                <label for="email" class="form-label">
                                    <i class="fas fa-envelope"></i>Email Address
                                </label>
                                <input type="email" name="email" id="email" class="form-control" placeholder="Enter your email" required>
                                <div class="input-icon">
                                    <i class="fas fa-envelope"></i>
                                </div>
                                <div class="invalid-feedback">Please enter a valid email address</div>
                            </div>
                            
                            <div class="form-group animate-fade-in" style="animation-delay: 0.2s">
                                <label for="password" class="form-label">
                                    <i class="fas fa-lock"></i>Password
                                </label>
                                <input type="password" name="pswd" id="password" class="form-control" placeholder="Enter your password" required>
                                <div class="input-icon">
                                    <i class="fas fa-lock"></i>
                                </div>
                                <span class="password-toggle" id="passwordToggle">
                                    <i class="fas fa-eye"></i>
                                </span>
                                <div class="invalid-feedback">Please enter your password</div>
                            </div>
                            
                            <div class="form-options animate-fade-in" style="animation-delay: 0.3s">
                                <div class="remember-me">
                                    <input type="checkbox" id="remember" name="remember">
                                    <label for="remember" class="mb-0">Remember me</label>
                                </div>
                                <a href="forgot-password.jsp" class="forgot-password">
                                    <i class="fas fa-key mr-1"></i>Forgot Password?
                                </a>
                            </div>
                            
                            <button type="submit" class="btn-login animate-fade-in" style="animation-delay: 0.4s">
                                <i class="fas fa-sign-in-alt mr-2"></i>Sign In
                            </button>
                            
                            <div class="social-login animate-fade-in" style="animation-delay: 0.5s">
                                <p>Or sign in with</p>
                                <div class="social-icons">
                                    <a href="#" class="social-btn facebook">
                                        <i class="fab fa-facebook-f"></i>
                                    </a>
                                    <a href="#" class="social-btn google">
                                        <i class="fab fa-google"></i>
                                    </a>
                                    <a href="#" class="social-btn twitter">
                                        <i class="fab fa-twitter"></i>
                                    </a>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </section>

        <%@include file="Footer_Bar.jsp" %>

        <!-- JavaScript -->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>

        <script src="js/javascript.js" type="text/javascript"></script>
        
        <!-- Enhanced Login Form JavaScript -->
        <script>
            $(document).ready(function() {
                // Password toggle functionality
                const passwordToggle = $('#passwordToggle');
                const passwordField = $('#password');
                
                passwordToggle.on('click', function() {
                    const type = passwordField.attr('type') === 'password' ? 'text' : 'password';
                    passwordField.attr('type', type);
                    
                    // Toggle icon
                    const icon = $(this).find('i');
                    icon.toggleClass('fa-eye fa-eye-slash');
                    
                    // Add animation
                    $(this).css('transform', 'translateY(-50%) scale(1.2)');
                    setTimeout(() => {
                        $(this).css('transform', 'translateY(-50%) scale(1)');
                    }, 200);
                });
                
                // Form validation
                const loginForm = $('#loginForm');
                
                loginForm.on('submit', function(e) {
                    let isValid = true;
                    
                    // Email validation
                    const email = $('#email').val();
                    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailRegex.test(email)) {
                        $('#email').addClass('is-invalid');
                        isValid = false;
                    } else {
                        $('#email').removeClass('is-invalid');
                    }
                    
                    // Password validation
                    const password = $('#password').val();
                    if (!password.trim()) {
                        $('#password').addClass('is-invalid');
                        isValid = false;
                    } else {
                        $('#password').removeClass('is-invalid');
                    }
                    
                    if (!isValid) {
                        e.preventDefault();
                        // Add shake animation to invalid fields
                        $('.is-invalid').each(function() {
                            $(this).css('animation', 'shake 0.5s ease');
                            setTimeout(() => {
                                $(this).css('animation', '');
                            }, 500);
                        });
                    }
                });
                
                // Real-time validation
                $('#email, #password').on('input', function() {
                    if ($(this).val().trim()) {
                        $(this).removeClass('is-invalid');
                    }
                });
                
                // Email validation on blur
                $('#email').on('blur', function() {
                    const email = $(this).val();
                    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    
                    if (email && !emailRegex.test(email)) {
                        $(this).addClass('is-invalid');
                        $(this).next('.invalid-feedback').text('Please enter a valid email address');
                    }
                });
                
                // Button hover effect
                $('.btn-login').hover(
                    function() {
                        $(this).css('transform', 'translateY(-3px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Animation for form elements
                $('.animate-fade-in').each(function(i) {
                    $(this).css('animation-delay', (i * 0.1) + 's');
                });
                
                // Add shake animation keyframes
                const style = document.createElement('style');
                style.textContent = `
                    @keyframes shake {
                        0%, 100% { transform: translateX(0); }
                        10%, 30%, 50%, 70%, 90% { transform: translateX(-5px); }
                        20%, 40%, 60%, 80% { transform: translateX(5px); }
                    }
                `;
                document.head.appendChild(style);
                
                // Auto-dismiss message alert after 5 seconds
                setTimeout(() => {
                    $('.message-alert').fadeOut(500, function() {
                        $(this).remove();
                    });
                }, 5000);
                
                // Prevent message alert from closing on hover
                $('.message-alert').hover(
                    function() {
                        clearTimeout(window.messageTimeout);
                    },
                    function() {
                        window.messageTimeout = setTimeout(() => {
                            $(this).fadeOut(500, function() {
                                $(this).remove();
                            });
                        }, 2000);
                    }
                );
            });
        </script>
    </body>
</html>