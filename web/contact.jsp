<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("User") == null) {
        response.sendRedirect("User_login_Page.jsp");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Contact Us - eNotes</title>
        <!--CSS File-->
        <link href="CSS/styles.css" rel="stylesheet" type="text/css"/>
        <!-- Bootstrap 4 -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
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
            }
            
            h1, h2, h3, h4, h5, h6 {
                font-family: 'Poppins', sans-serif;
                font-weight: 600;
            }
            
            /* Contact Hero Section */
            .contact-hero {
                background: var(--gradient-primary);
                color: white;
                padding: 100px 0 60px;
                position: relative;
                overflow: hidden;
            }
            
            .contact-hero::before {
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
            
            .contact-hero-content {
                position: relative;
                z-index: 2;
                text-align: center;
                max-width: 800px;
                margin: 0 auto;
            }
            
            .contact-badge {
                display: inline-block;
                background: rgba(76, 201, 240, 0.2);
                color: var(--accent-color);
                padding: 8px 20px;
                border-radius: 50px;
                font-size: 0.9rem;
                font-weight: 600;
                letter-spacing: 1px;
                margin-bottom: 20px;
                border: 1px solid rgba(76, 201, 240, 0.3);
            }
            
            .contact-hero h1 {
                font-size: 2.5rem;
                font-weight: 800;
                margin-bottom: 15px;
                line-height: 1.2;
            }
            
            .contact-hero p {
                font-size: 1.1rem;
                opacity: 0.9;
                line-height: 1.7;
                margin-bottom: 30px;
            }
            
            /* Contact Info Section */
            .contact-info-section {
                padding: 80px 0 40px;
                background: white;
            }
            
            .contact-info-card {
                background: white;
                border-radius: 12px;
                padding: 30px;
                text-align: center;
                box-shadow: var(--shadow);
                height: 100%;
                transition: var(--transition);
                border-top: 3px solid transparent;
                margin-bottom: 30px;
            }
            
            .contact-info-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
                border-top: 3px solid var(--primary-color);
            }
            
            .contact-icon {
                width: 70px;
                height: 70px;
                background: rgba(67, 97, 238, 0.1);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 20px;
                color: var(--primary-color);
                font-size: 1.8rem;
            }
            
            .contact-info-card h3 {
                font-size: 1.3rem;
                margin-bottom: 15px;
                color: var(--dark-color);
            }
            
            .contact-info-card p {
                font-size: 0.95rem;
                color: #6c757d;
                margin: 0;
                line-height: 1.6;
            }
            
            /* Enhanced Contact Form Section */
            .contact-form-section {
                padding: 40px 0 80px;
                background: white;
            }
            
            .section-title {
                text-align: center;
                margin-bottom: 50px;
            }
            
            .section-title h2 {
                font-size: 2.2rem;
                color: var(--secondary-color);
                margin-bottom: 15px;
            }
            
            .section-title p {
                color: #6c757d;
                max-width: 700px;
                margin: 0 auto;
                font-size: 1.1rem;
            }
            
            /* Enhanced Contact Form */
            .contact-form-wrapper {
                background: white;
                border-radius: 20px;
                box-shadow: var(--shadow);
                padding: 50px;
                position: relative;
                overflow: hidden;
                border: 1px solid rgba(0,0,0,0.05);
            }
            
            .contact-form-wrapper::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 5px;
                background: var(--gradient-primary);
            }
            
            .form-group {
                margin-bottom: 30px;
                position: relative;
            }
            
            .form-control {
                border: 2px solid #e9ecef;
                border-radius: 10px;
                padding: 15px 20px;
                font-size: 1rem;
                transition: var(--transition);
                background: #f8f9fa;
            }
            
            .form-control:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 0.2rem rgba(67, 97, 238, 0.25);
                background: white;
            }
            
            .form-label {
                display: block;
                margin-bottom: 8px;
                font-weight: 500;
                color: var(--dark-color);
            }
            
            .form-label i {
                color: var(--primary-color);
                margin-right: 8px;
            }
            
            textarea.form-control {
                min-height: 150px;
                resize: vertical;
            }
            
            .btn-submit {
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
                margin: 40px auto 0;
                min-width: 200px;
                position: relative;
                overflow: hidden;
            }
            
            .btn-submit:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 25px rgba(67, 97, 238, 0.4);
                color: white;
            }
            
            .btn-submit:active {
                transform: translateY(-1px);
            }
            
            .btn-submit::after {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
                transition: 0.5s;
            }
            
            .btn-submit:hover::after {
                left: 100%;
            }
            
            /* Custom scrollbar for textarea */
            textarea::-webkit-scrollbar {
                width: 8px;
            }
            
            textarea::-webkit-scrollbar-track {
                background: #f1f1f1;
                border-radius: 4px;
            }
            
            textarea::-webkit-scrollbar-thumb {
                background: var(--primary-color);
                border-radius: 4px;
            }
            
            textarea::-webkit-scrollbar-thumb:hover {
                background: var(--secondary-color);
            }
            
            /* ========== RESPONSIVE BREAKPOINTS ========== */
            
            @media (max-width: 992px) {
                .contact-hero h1 {
                    font-size: 2.2rem;
                }
                
                .contact-form-wrapper {
                    padding: 40px 30px;
                }
                
                .section-title h2 {
                    font-size: 2rem;
                }
            }
            
            @media (max-width: 768px) {
                .contact-hero {
                    padding: 60px 0 30px;
                }
                
                .contact-hero h1 {
                    font-size: 2rem;
                }
                
                .contact-hero p {
                    font-size: 1rem;
                }
                
                .contact-info-section,
                .contact-form-section {
                    padding: 60px 0;
                }
                
                .section-title h2 {
                    font-size: 1.8rem;
                }
                
                .contact-form-wrapper {
                    padding: 30px 20px;
                }
                
                .btn-submit {
                    padding: 12px 30px;
                    font-size: 1rem;
                }
                
                .contact-info-card {
                    padding: 20px;
                }
            }
            
            @media (max-width: 576px) {
                .contact-hero h1 {
                    font-size: 1.8rem;
                }
                
                .contact-badge {
                    font-size: 0.8rem;
                    padding: 6px 15px;
                }
                
                .contact-info-card {
                    padding: 20px;
                }
                
                .contact-icon {
                    width: 60px;
                    height: 60px;
                    font-size: 1.5rem;
                }
                
                .section-title h2 {
                    font-size: 1.6rem;
                }
                
                .section-title p {
                    font-size: 1rem;
                }
                
                .form-control {
                    padding: 12px 15px;
                    font-size: 0.95rem;
                }
                
                .btn-submit {
                    width: 100%;
                    max-width: 300px;
                }
            }
            
            @media (max-width: 400px) {
                .contact-hero h1 {
                    font-size: 1.6rem;
                }
                
                .contact-hero p {
                    font-size: 0.95rem;
                }
                
                .section-title h2 {
                    font-size: 1.4rem;
                }
                
                .contact-form-wrapper {
                    padding: 20px 15px;
                }
                
                .form-control {
                    padding: 10px 12px;
                }
            }
        </style>
    </head>
    <body>
        <%@include file="HomeNavBar.jsp" %>

        <!-- Contact Form Section -->
        <section class="contact-form-section">
            <div class="container">
                <div class="section-title">
                    <h2>Send Us a Message</h2>
                    <p>Fill out the form below and we'll get back to you as soon as possible</p>
                </div>
                
                <div class="row justify-content-center">
                    <div class="col-lg-10">
                        <div class="contact-form-wrapper">
                            <form action="feedbackServlet" name="sentMessage" id="contactForm" novalidate="novalidate">
                                <div class="form-group">
                                    <label for="name" class="form-label">
                                        <i class="fas fa-user"></i>Your Name
                                    </label>
                                    <input type="text" name="name" class="form-control" id="name" placeholder="Enter your full name" required="required" data-validation-required-message="Please enter your name" />
                                    <p class="help-block text-danger"></p>
                                </div>
                                
                                <div class="form-group">
                                    <label for="email" class="form-label">
                                        <i class="fas fa-envelope"></i>Your Email
                                    </label>
                                    <input type="email" name="email" class="form-control" id="email" placeholder="Enter your email address" required="required" data-validation-required-message="Please enter your email" />
                                    <p class="help-block text-danger"></p>
                                </div>
                                
                                <div class="form-group">
                                    <label for="subject" class="form-label">
                                        <i class="fas fa-tag"></i>Subject
                                    </label>
                                    <input type="text" name="subject" class="form-control" id="subject" placeholder="Enter the subject" required="required" data-validation-required-message="Please enter a subject" />
                                    <p class="help-block text-danger"></p>
                                </div>
                                
                                <div class="form-group">
                                    <label for="message" class="form-label">
                                        <i class="fas fa-comment-dots"></i>Your Message
                                    </label>
                                    <textarea name="message" class="form-control" id="message" placeholder="Write your message here..." rows="5" required="required" data-validation-required-message="Please enter your message"></textarea>
                                    <p class="help-block text-danger"></p>
                                    <small class="form-text text-muted">Maximum 500 characters</small>
                                </div>
                                
                                <button type="submit" class="btn-submit" id="sendMessageButton">
                                    <i class="fas fa-paper-plane mr-2"></i>Send Message
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <%@include file="Footer_Bar.jsp" %>

        <!-- Profile Modal -->
        <div class="modal fade" id="profile-Modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header primary-background text-white">
                        <h5 class="modal-title" id="exampleModalLabel">
                            <i class="fas fa-user-circle mr-2"></i>eNotes - Profile Details
                        </h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true" style="color: white;">&times;</span>
                        </button>
                    </div>
                    <%
                        try {
                            String email = session.getAttribute("User").toString();
                            DB.DBConnection db = new DB.DBConnection();
                            db.pstmt = db.con.prepareStatement("SELECT id,NAME,email,gender,about,rdate FROM USER where email=?");
                            db.pstmt.setString(1, email);
                            db.rst = db.pstmt.executeQuery();
                            if (db.rst.next()) {
                    %>
                    <div class="modal-body">
                        <div class="container">
                            <h4 class="text-center mb-4" style="color: var(--primary-color);">Your Profile Information</h4>
                            
                            <div class="profile-detail-item">
                                <div class="row mb-3">
                                    <div class="col-4 font-weight-bold text-primary">User ID:</div>
                                    <div class="col-8">
                                        <span class="badge badge-primary">#<%= db.rst.getInt(1) %></span>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-4 font-weight-bold text-primary">Full Name:</div>
                                    <div class="col-8">
                                        <i class="fas fa-user mr-2 text-muted"></i>
                                        <%= db.rst.getString(2) %>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-4 font-weight-bold text-primary">Email:</div>
                                    <div class="col-8">
                                        <i class="fas fa-envelope mr-2 text-muted"></i>
                                        <%= db.rst.getString(3) %>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-4 font-weight-bold text-primary">Gender:</div>
                                    <div class="col-8">
                                        <i class="fas fa-<%= db.rst.getString(4).equals("Male") ? "male" : "female" %> mr-2 text-muted"></i>
                                        <%= db.rst.getString(4) %>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-4 font-weight-bold text-primary">About:</div>
                                    <div class="col-8">
                                        <i class="fas fa-info-circle mr-2 text-muted"></i>
                                        <%= db.rst.getString(5) != null ? db.rst.getString(5) : "Not specified" %>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-4 font-weight-bold text-primary">Registered:</div>
                                    <div class="col-8">
                                        <i class="fas fa-calendar-alt mr-2 text-muted"></i>
                                        <%= db.rst.getString(6) %>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>

        <!--JavaScript-->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
        <script src="js/javascript.js" type="text/javascript"></script>
        
        <!-- Enhanced Contact Form JavaScript -->
        <script>
            $(document).ready(function() {
                // Character counter for message textarea
                $('#message').on('input', function() {
                    const maxLength = 500;
                    const currentLength = $(this).val().length;
                    const counter = $(this).next('.help-block').next('.form-text');
                    
                    if (currentLength > maxLength) {
                        $(this).addClass('is-invalid');
                        $(this).next('.help-block').text(`Message cannot exceed ${maxLength} characters`);
                    } else {
                        $(this).removeClass('is-invalid');
                        $(this).next('.help-block').text('');
                    }
                });
                
                // Form validation
                $('#contactForm').on('submit', function(e) {
                    let isValid = true;
                    
                    // Reset all error messages
                    $('.help-block').text('');
                    $('.form-control').removeClass('is-invalid');
                    
                    // Validate each field
                    $('#name, #email, #subject, #message').each(function() {
                        if (!$(this).val().trim()) {
                            $(this).addClass('is-invalid');
                            $(this).next('.help-block').text($(this).data('validation-required-message'));
                            isValid = false;
                        }
                    });
                    
                    // Validate email format
                    const email = $('#email').val();
                    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (email && !emailRegex.test(email)) {
                        $('#email').addClass('is-invalid');
                        $('#email').next('.help-block').text('Please enter a valid email address');
                        isValid = false;
                    }
                    
                    // Validate message length
                    const message = $('#message').val();
                    if (message && message.length > 500) {
                        $('#message').addClass('is-invalid');
                        $('#message').next('.help-block').text('Message cannot exceed 500 characters');
                        isValid = false;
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
                $('input, textarea').on('input', function() {
                    if ($(this).val().trim()) {
                        $(this).removeClass('is-invalid');
                        $(this).next('.help-block').text('');
                    }
                });
                
                // Button hover effect
                $('.btn-submit').hover(
                    function() {
                        $(this).css('transform', 'translateY(-3px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Add shake animation keyframes
                const style = document.createElement('style');
                style.textContent = `
                    @keyframes shake {
                        0%, 100% { transform: translateX(0); }
                        10%, 30%, 50%, 70%, 90% { transform: translateX(-5px); }
                        20%, 40%, 60%, 80% { transform: translateX(5px); }
                    }
                    
                    .is-invalid {
                        border-color: #dc3545 !important;
                        background-color: #fff8f8 !important;
                    }
                    
                    .help-block.text-danger {
                        font-size: 0.875rem;
                        margin-top: 0.25rem;
                    }
                    
                    .profile-detail-item {
                        padding: 10px;
                        background: #f8f9fa;
                        border-radius: 8px;
                        margin-bottom: 15px;
                    }
                    
                    .profile-detail-item .row {
                        padding: 8px 0;
                        border-bottom: 1px solid #dee2e6;
                    }
                    
                    .profile-detail-item .row:last-child {
                        border-bottom: none;
                    }
                `;
                document.head.appendChild(style);
                
                // Contact info cards hover effect
                $('.contact-info-card').hover(
                    function() {
                        $(this).css('transform', 'translateY(-10px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
            });
        </script>
    </body>
</html>