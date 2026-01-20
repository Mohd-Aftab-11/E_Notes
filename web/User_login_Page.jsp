<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register - eNotes</title>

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
        
        <!-- SweetAlert CSS -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
        
        <style>
            :root {
                --primary-color: #4361ee;
                --secondary-color: #3a0ca3;
                --accent-color: #4cc9f0;
                --light-color: #f8f9fa;
                --dark-color: #212529;
                --success-color: #28a745;
                --warning-color: #ffc107;
                --danger-color: #dc3545;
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
            
            /* Registration Hero Section */
            .register-hero {
                flex: 1;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 40px 20px;
                min-height: calc(100vh - 160px);
                position: relative;
                overflow: hidden;
            }
            
            .register-hero::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: var(--gradient-primary);
                clip-path: polygon(0 0, 100% 0, 100% 20%, 0 80%);
                opacity: 0.08;
                z-index: 1;
            }
            
            .register-hero::after {
                content: '';
                position: absolute;
                bottom: 0;
                right: 0;
                width: 100%;
                height: 100%;
                background: var(--gradient-secondary);
                clip-path: polygon(0 80%, 100% 20%, 100% 100%, 0 100%);
                opacity: 0.05;
                z-index: 1;
            }
            
            /* Registration Container */
            .register-container {
                position: relative;
                z-index: 2;
                width: 100%;
                max-width: 1200px;
                margin: 0 auto;
            }
            
            /* Registration Card */
            .register-card {
                background: white;
                border-radius: 20px;
                box-shadow: var(--shadow);
                overflow: hidden;
                display: flex;
                min-height: 700px;
                transition: var(--transition);
            }
            
            .register-card:hover {
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
                transform: translateY(-5px);
            }
            
            /* Left Panel - Welcome Section */
            .register-left-panel {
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
            
            .register-left-panel::before {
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
            
            .benefits-list {
                list-style: none;
                padding: 0;
                text-align: left;
                margin: 30px 0;
            }
            
            .benefits-list li {
                margin-bottom: 15px;
                display: flex;
                align-items: center;
            }
            
            .benefits-list i {
                color: var(--accent-color);
                margin-right: 15px;
                font-size: 1.2rem;
                width: 25px;
            }
            
            /* Right Panel - Registration Form */
            .register-right-panel {
                flex: 1.2;
                padding: 60px 50px;
                display: flex;
                flex-direction: column;
                justify-content: center;
            }
            
            .register-header {
                text-align: center;
                margin-bottom: 40px;
            }
            
            .register-icon {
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
            
            .register-header h2 {
                font-size: 2rem;
                color: var(--secondary-color);
                margin-bottom: 10px;
            }
            
            .register-header p {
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
            
            /* Password Strength Indicator */
            .password-strength {
                margin-top: 8px;
                height: 4px;
                border-radius: 2px;
                background: #e9ecef;
                overflow: hidden;
            }
            
            .password-strength-meter {
                height: 100%;
                width: 0%;
                transition: var(--transition);
            }
            
            .password-strength.weak .password-strength-meter {
                width: 25%;
                background: var(--danger-color);
            }
            
            .password-strength.fair .password-strength-meter {
                width: 50%;
                background: var(--warning-color);
            }
            
            .password-strength.good .password-strength-meter {
                width: 75%;
                background: #ffc107;
            }
            
            .password-strength.strong .password-strength-meter {
                width: 100%;
                background: var(--success-color);
            }
            
            .password-strength-text {
                font-size: 0.8rem;
                margin-top: 4px;
                color: #6c757d;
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
            
            /* Gender Selection */
            .gender-group {
                display: flex;
                gap: 30px;
                margin-top: 8px;
            }
            
            .gender-option {
                display: flex;
                align-items: center;
                cursor: pointer;
            }
            
            .gender-option input[type="radio"] {
                display: none;
            }
            
            .gender-label {
                display: flex;
                align-items: center;
                padding: 10px 20px;
                border: 2px solid #e9ecef;
                border-radius: 10px;
                transition: var(--transition);
                cursor: pointer;
                background: #f8f9fa;
            }
            
            .gender-label i {
                margin-right: 10px;
                font-size: 1.2rem;
                color: #6c757d;
            }
            
            .gender-option input[type="radio"]:checked + .gender-label {
                border-color: var(--primary-color);
                background: rgba(67, 97, 238, 0.05);
                color: var(--primary-color);
            }
            
            .gender-option input[type="radio"]:checked + .gender-label i {
                color: var(--primary-color);
            }
            
            /* About Textarea */
            .about-textarea {
                min-height: 120px;
                resize: vertical;
            }
            
            /* Terms and Conditions */
            .terms-group {
                margin: 30px 0;
                padding: 20px;
                background: #f8f9fa;
                border-radius: 10px;
                border: 1px solid #e9ecef;
            }
            
            .terms-content {
                max-height: 150px;
                overflow-y: auto;
                margin-bottom: 15px;
                padding: 15px;
                background: white;
                border-radius: 5px;
                border: 1px solid #e9ecef;
                font-size: 0.9rem;
                color: #6c757d;
            }
            
            .terms-content::-webkit-scrollbar {
                width: 6px;
            }
            
            .terms-content::-webkit-scrollbar-track {
                background: #f1f1f1;
                border-radius: 3px;
            }
            
            .terms-content::-webkit-scrollbar-thumb {
                background: #c1c1c1;
                border-radius: 3px;
            }
            
            .terms-content::-webkit-scrollbar-thumb:hover {
                background: #a1a1a1;
            }
            
            .terms-checkbox {
                display: flex;
                align-items: center;
            }
            
            .terms-checkbox input {
                margin-right: 10px;
                transform: scale(1.2);
            }
            
            .terms-checkbox label {
                margin-bottom: 0;
                cursor: pointer;
            }
            
            /* Submit Button */
            .btn-register {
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
            
            .btn-register:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 25px rgba(67, 97, 238, 0.4);
                color: white;
            }
            
            .btn-register:active {
                transform: translateY(-1px);
            }
            
            .btn-register::after {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
                transition: 0.5s;
            }
            
            .btn-register:hover::after {
                left: 100%;
            }
            
            /* Loading Spinner */
            .loading-spinner {
                display: none;
                text-align: center;
                margin: 20px 0;
            }
            
            .spinner {
                border: 3px solid #f3f3f3;
                border-top: 3px solid var(--primary-color);
                border-radius: 50%;
                width: 40px;
                height: 40px;
                animation: spin 1s linear infinite;
                margin: 0 auto;
            }
            
            @keyframes spin {
                0% { transform: rotate(0deg); }
                100% { transform: rotate(360deg); }
            }
            
            /* Login Link */
            .login-link {
                text-align: center;
                margin-top: 30px;
                padding-top: 20px;
                border-top: 1px solid #e9ecef;
            }
            
            .login-link p {
                color: #6c757d;
                margin-bottom: 10px;
            }
            
            .btn-login {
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
            
            .btn-login:hover {
                background: var(--primary-color);
                color: white;
                transform: translateY(-3px);
                text-decoration: none;
            }
            
            /* ========== RESPONSIVE BREAKPOINTS ========== */
            
            @media (max-width: 992px) {
                .register-card {
                    flex-direction: column;
                    min-height: auto;
                }
                
                .register-left-panel,
                .register-right-panel {
                    padding: 40px 30px;
                }
                
                .welcome-content h1 {
                    font-size: 2rem;
                }
                
                .register-header h2 {
                    font-size: 1.8rem;
                }
                
                .gender-group {
                    flex-direction: column;
                    gap: 10px;
                }
            }
            
            @media (max-width: 768px) {
                .register-hero {
                    padding: 20px 15px;
                    min-height: auto;
                }
                
                .register-card {
                    border-radius: 15px;
                }
                
                .register-left-panel,
                .register-right-panel {
                    padding: 30px 25px;
                }
                
                .welcome-icon {
                    font-size: 3rem;
                }
                
                .welcome-content h1 {
                    font-size: 1.8rem;
                }
                
                .register-icon {
                    width: 70px;
                    height: 70px;
                    font-size: 1.8rem;
                }
                
                .register-header h2 {
                    font-size: 1.6rem;
                }
                
                .btn-register {
                    padding: 12px 30px;
                    font-size: 1rem;
                }
            }
            
            @media (max-width: 576px) {
                .register-left-panel,
                .register-right-panel {
                    padding: 25px 20px;
                }
                
                .welcome-content h1 {
                    font-size: 1.6rem;
                }
                
                .welcome-content p {
                    font-size: 1rem;
                }
                
                .register-header h2 {
                    font-size: 1.4rem;
                }
                
                .form-control {
                    padding: 12px 40px 12px 15px;
                    font-size: 0.95rem;
                }
                
                .gender-label {
                    padding: 8px 15px;
                    font-size: 0.9rem;
                }
                
                .terms-content {
                    max-height: 100px;
                }
                
                .btn-login {
                    padding: 10px 25px;
                    font-size: 0.9rem;
                }
            }
            
            @media (max-width: 400px) {
                .register-left-panel,
                .register-right-panel {
                    padding: 20px 15px;
                }
                
                .welcome-content h1 {
                    font-size: 1.4rem;
                }
                
                .register-header h2 {
                    font-size: 1.3rem;
                }
                
                .form-control {
                    padding: 10px 35px 10px 12px;
                }
                
                .benefits-list li {
                    font-size: 0.9rem;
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
            
            /* Validation Styles */
            .is-valid {
                border-color: var(--success-color) !important;
            }
            
            .is-invalid {
                border-color: var(--danger-color) !important;
            }
            
            .valid-feedback,
            .invalid-feedback {
                display: block;
                margin-top: 5px;
                font-size: 0.85rem;
            }
        </style>
    </head>
    <body>
        <!-- Navigation Bar -->
        <%@include file="Nav_Bar.jsp" %>

        <!-- Registration Section -->
        <section class="register-hero">
            <div class="register-container">
                <div class="register-card">
                    <!-- Left Panel - Welcome Section -->
                    <div class="register-left-panel">
                        <div class="welcome-content">
                            <div class="welcome-icon">
                                <i class="fas fa-user-plus"></i>
                            </div>
                            <h1>Join Our Learning Community!</h1>
                            <p>Create your eNotes account and unlock access to thousands of study materials, interactive courses, and collaborative learning tools.</p>
                            
                            <ul class="benefits-list">
                                <li><i class="fas fa-check-circle"></i> Access premium study materials</li>
                                <li><i class="fas fa-check-circle"></i> Personalized learning paths</li>
                                <li><i class="fas fa-check-circle"></i> Progress tracking & analytics</li>
                                <li><i class="fas fa-check-circle"></i> 24/7 support available</li>
                                <li><i class="fas fa-check-circle"></i> Mobile-friendly platform</li>
                                <li><i class="fas fa-check-circle"></i> Collaborative study groups</li>
                            </ul>
                            
                            <div class="mt-4">
                                <p class="mb-2">Already have an account?</p>
                                <a href="Sign_Up.jsp" class="btn-login">
                                    <i class="fas fa-sign-in-alt mr-2"></i>Login Here
                                </a>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Right Panel - Registration Form -->
                    <div class="register-right-panel">
                        <div class="register-header">
                            <div class="register-icon">
                                <i class="fas fa-user-circle"></i>
                            </div>
                            <h2>Create Your Account</h2>
                            <p>Fill in your details to get started</p>
                        </div>
                        
                        <form id="reg-form" action="Singup" method="POST">
                            <div class="form-group animate-fade-in" style="animation-delay: 0.1s">
                                <label for="user_name" class="form-label">
                                    <i class="fas fa-user"></i>Full Name
                                </label>
                                <input type="text" name="user_name" id="user_name" class="form-control" placeholder="Enter your full name" required>
                                <div class="input-icon">
                                    <i class="fas fa-user"></i>
                                </div>
                                <div class="invalid-feedback">Please enter your name</div>
                            </div>
                            
                            <div class="form-group animate-fade-in" style="animation-delay: 0.2s">
                                <label for="email" class="form-label">
                                    <i class="fas fa-envelope"></i>Email Address
                                </label>
                                <input type="email" name="email" id="email" class="form-control" placeholder="Enter your email" required>
                                <div class="input-icon">
                                    <i class="fas fa-envelope"></i>
                                </div>
                                <div class="invalid-feedback">Please enter a valid email address</div>
                                <small class="form-text text-muted">We'll never share your email with anyone else.</small>
                            </div>
                            
                            <div class="form-group animate-fade-in" style="animation-delay: 0.3s">
                                <label for="pswd" class="form-label">
                                    <i class="fas fa-lock"></i>Password
                                </label>
                                <input type="password" name="pswd" id="pswd" class="form-control" placeholder="Create a strong password" required>
                                <div class="input-icon">
                                    <i class="fas fa-lock"></i>
                                </div>
                                <span class="password-toggle" id="passwordToggle">
                                    <i class="fas fa-eye"></i>
                                </span>
                                <div class="password-strength" id="passwordStrength">
                                    <div class="password-strength-meter"></div>
                                </div>
                                <div class="password-strength-text" id="passwordStrengthText"></div>
                                <div class="invalid-feedback">Password must be at least 8 characters</div>
                            </div>
                            
                            <div class="form-group animate-fade-in" style="animation-delay: 0.4s">
                                <label class="form-label">
                                    <i class="fas fa-venus-mars"></i>Gender
                                </label>
                                <div class="gender-group">
                                    <div class="gender-option">
                                        <input type="radio" id="male" name="gender" value="Male">
                                        <label for="male" class="gender-label">
                                            <i class="fas fa-male"></i>Male
                                        </label>
                                    </div>
                                    <div class="gender-option">
                                        <input type="radio" id="female" name="gender" value="Female">
                                        <label for="female" class="gender-label">
                                            <i class="fas fa-female"></i>Female
                                        </label>
                                    </div>
                                </div>
                                <div class="invalid-feedback">Please select your gender</div>
                            </div>
                            
                            <div class="form-group animate-fade-in" style="animation-delay: 0.5s">
                                <label for="about" class="form-label">
                                    <i class="fas fa-info-circle"></i>About Yourself
                                </label>
                                <textarea name="about" id="about" class="form-control about-textarea" rows="4" placeholder="Tell us something about yourself (optional)"></textarea>
                                <div class="input-icon">
                                    <i class="fas fa-pen"></i>
                                </div>
                            </div>
                            
                            <div class="terms-group animate-fade-in" style="animation-delay: 0.6s">
                                <div class="terms-content">
                                    <h6>Terms & Conditions</h6>
                                    <p>By creating an account, you agree to our Terms of Service and Privacy Policy. You consent to receiving communications from us regarding your account and our services.</p>
                                    <p>Your data will be protected according to our Privacy Policy. You can manage your communication preferences in your account settings.</p>
                                    <p>We reserve the right to modify these terms at any time. Continued use of our services constitutes acceptance of any changes.</p>
                                </div>
                                <div class="terms-checkbox">
                                    <input type="checkbox" name="check" id="termsCheck" required>
                                    <label for="termsCheck">I agree to the Terms & Conditions</label>
                                </div>
                                <div class="invalid-feedback">You must agree to the terms and conditions</div>
                            </div>
                            
                            <!-- Loading Spinner -->
                            <div class="loading-spinner" id="loader">
                                <div class="spinner"></div>
                                <p class="mt-2">Creating your account...</p>
                            </div>
                            
                            <button type="submit" class="btn-register animate-fade-in" style="animation-delay: 0.7s" id="submit-btn">
                                <i class="fas fa-user-plus mr-2"></i>Create Account
                            </button>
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
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <script src="js/javascript.js" type="text/javascript"></script>
        
        <!-- Enhanced Registration Form JavaScript -->
        <script>
            $(document).ready(function() {
                // Password toggle functionality
                const passwordToggle = $('#passwordToggle');
                const passwordField = $('#pswd');
                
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
                
                // Password strength indicator
                passwordField.on('input', function() {
                    const password = $(this).val();
                    const strengthMeter = $('#passwordStrength');
                    const strengthText = $('#passwordStrengthText');
                    
                    // Calculate password strength
                    let strength = 0;
                    let text = '';
                    
                    if (password.length >= 8) strength++;
                    if (password.match(/[a-z]/)) strength++;
                    if (password.match(/[A-Z]/)) strength++;
                    if (password.match(/[0-9]/)) strength++;
                    if (password.match(/[^a-zA-Z0-9]/)) strength++;
                    
                    // Update strength meter
                    strengthMeter.removeClass('weak fair good strong');
                    
                    if (password.length === 0) {
                        text = 'Enter a password';
                        strengthMeter.addClass('weak');
                    } else if (password.length < 8) {
                        text = 'Too short';
                        strengthMeter.addClass('weak');
                    } else {
                        switch(strength) {
                            case 1:
                            case 2:
                                text = 'Weak';
                                strengthMeter.addClass('weak');
                                break;
                            case 3:
                                text = 'Fair';
                                strengthMeter.addClass('fair');
                                break;
                            case 4:
                                text = 'Good';
                                strengthMeter.addClass('good');
                                break;
                            case 5:
                                text = 'Strong';
                                strengthMeter.addClass('strong');
                                break;
                        }
                    }
                    
                    strengthText.text(text);
                });
                
                // Form validation
                const regForm = $('#reg-form');
                const submitBtn = $('#submit-btn');
                const loader = $('#loader');
                
                regForm.on('submit', function(event) {
                    event.preventDefault();
                    
                    // Validate form
                    let isValid = true;
                    
                    // Name validation
                    const userName = $('#user_name').val();
                    if (!userName.trim()) {
                        $('#user_name').addClass('is-invalid');
                        isValid = false;
                    } else {
                        $('#user_name').removeClass('is-invalid');
                    }
                    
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
                    const password = $('#pswd').val();
                    if (password.length < 8) {
                        $('#pswd').addClass('is-invalid');
                        isValid = false;
                    } else {
                        $('#pswd').removeClass('is-invalid');
                    }
                    
                    // Gender validation
                    const gender = $('input[name="gender"]:checked').val();
                    if (!gender) {
                        $('.gender-group').next('.invalid-feedback').show();
                        isValid = false;
                    } else {
                        $('.gender-group').next('.invalid-feedback').hide();
                    }
                    
                    // Terms validation
                    const terms = $('#termsCheck').is(':checked');
                    if (!terms) {
                        $('#termsCheck').next().next('.invalid-feedback').show();
                        isValid = false;
                    } else {
                        $('#termsCheck').next().next('.invalid-feedback').hide();
                    }
                    
                    if (!isValid) {
                        // Add shake animation to invalid fields
                        $('.is-invalid').each(function() {
                            $(this).css('animation', 'shake 0.5s ease');
                            setTimeout(() => {
                                $(this).css('animation', '');
                            }, 500);
                        });
                        return false;
                    }
                    
                    // Show loading spinner
                    submitBtn.hide();
                    loader.show();
                    
                    // Prepare form data
                    let formData = new FormData(this);
                    
                    // Send AJAX request
                    $.ajax({
                        url: "Singup",
                        type: "POST",
                        data: formData,
                        success: function(data, textStatus, jqXHR) {
                            console.log(data);
                            submitBtn.show();
                            loader.hide();
                            
                            if (data.trim() === 'done') {
                                Swal.fire({
                                    icon: 'success',
                                    title: 'Registration Successful!',
                                    text: 'Your account has been created successfully.',
                                    showConfirmButton: false,
                                    timer: 2000
                                }).then(() => {
                                    window.location = "Admin_Home.jsp";
                                });
                            } else {
                                Swal.fire({
                                    icon: 'error',
                                    title: 'Registration Failed',
                                    text: data,
                                    confirmButtonColor: '#4361ee'
                                });
                            }
                        },
                        error: function(jqXHR, textStatus, errorThrown) {
                            console.log(jqXHR);
                            submitBtn.show();
                            loader.hide();
                            
                            Swal.fire({
                                icon: 'error',
                                title: 'Error',
                                text: 'Something went wrong. Please try again.',
                                confirmButtonColor: '#4361ee'
                            });
                        },
                        processData: false,
                        contentType: false
                    });
                });
                
                // Real-time validation
                $('#user_name, #email, #pswd').on('input', function() {
                    if ($(this).val().trim()) {
                        $(this).removeClass('is-invalid');
                    }
                });
                
                $('input[name="gender"]').on('change', function() {
                    $('.gender-group').next('.invalid-feedback').hide();
                });
                
                $('#termsCheck').on('change', function() {
                    $(this).next().next('.invalid-feedback').hide();
                });
                
                // Button hover effect
                $('.btn-register').hover(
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
            });
        </script>
    </body>
</html>