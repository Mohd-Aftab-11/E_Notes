<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("User") == null)
    {
        response.sendRedirect("User_login_Page.jsp");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Dashboard - eNotes</title>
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
            }
            
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            
            body {
                font-family: 'Open Sans', sans-serif;
                background-color: #f8f9fa;
                min-height: 100vh;
            }
            
            h1, h2, h3, h4, h5, h6 {
                font-family: 'Poppins', sans-serif;
                font-weight: 600;
            }
            
            /* Enhanced Navbar Styles */
            .primary-background {
                background: var(--gradient-primary) !important;
                box-shadow: 0 4px 20px rgba(67, 97, 238, 0.3);
                transition: all 0.4s ease;
                padding: 0.8rem 1rem;
            }
            
            
            .navbar-brand {
            font-weight: 800;
            font-size: 1.8rem;
            letter-spacing: 0.5px;
            color: white !important;
            display: flex;
            align-items: center;
            transition: all 0.3s ease;
        }
            
            .navbar-brand:hover {
                transform: translateY(-2px);
                text-shadow: 0 2px 10px rgba(255, 255, 255, 0.3);
            }
            
            .navbar-brand span {
                margin-right: 10px;
                font-size: 1.6rem;
                color: #ffd166;
                animation: pulse 2s infinite;
            }
            
            @keyframes pulse {
                0% { transform: scale(1); }
                50% { transform: scale(1.1); }
                100% { transform: scale(1); }
            }
            
            
            
            .nav-item {
                margin: 0 5px;
                position: relative;
            }
            
            .nav-link {
                color: rgba(255, 255, 255, 0.9) !important;
                padding: 0.7rem 1rem !important;
                border-radius: 8px;
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                font-weight: 500;
            }
            
            .nav-link span {
                margin-right: 8px;
                font-size: 1.1rem;
            }
            
            .nav-link:hover {
                color: white !important;
                background-color: rgba(255, 255, 255, 0.15);
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            }
            
            .nav-item.active .nav-link {
                background-color: rgba(255, 255, 255, 0.2);
                color: white !important;
                font-weight: 600;
            }
            
            .nav-item.active .nav-link::after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 15%;
                width: 70%;
                height: 3px;
                background-color: #ffd166;
                border-radius: 2px;
            }
            
            /* Logout Button */
            .logout-btn {
                background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
                color: white !important;
                font-weight: 600;
                margin-left: 10px;
                box-shadow: 0 4px 12px rgba(238, 90, 82, 0.4);
            }
            
            .logout-btn:hover {
                background: linear-gradient(135deg, #ff5252 0%, #e74c3c 100%);
                transform: translateY(-3px);
                box-shadow: 0 6px 16px rgba(238, 90, 82, 0.5);
            }
            
            /* Mobile Toggle Button */
            .navbar-toggler {
                border: 2px solid rgba(255, 255, 255, 0.3);
                padding: 0.4rem 0.7rem;
            }
            
            .navbar-toggler:focus {
                outline: none;
                box-shadow: 0 0 0 3px rgba(255, 255, 255, 0.3);
            }
            
            .navbar-toggler-icon {
                background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' width='30' height='30' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255, 255, 255, 0.9%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
            }
            
            /* User Dashboard Styles */
            .dashboard-hero {
                background: var(--gradient-primary);
                color: white;
                padding: 100px 0 60px;
                margin-top: -1px;
                text-align: center;
                position: relative;
                overflow: hidden;
            }
            
            .dashboard-hero::before {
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
            
            .welcome-card {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(10px);
                border-radius: 20px;
                padding: 40px;
                border: 1px solid rgba(255, 255, 255, 0.2);
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            }
            
            .welcome-icon {
                font-size: 4rem;
                margin-bottom: 20px;
                color: #ffd166;
            }
            
            .dashboard-title {
                font-size: 2.5rem;
                font-weight: 800;
                margin-bottom: 15px;
            }
            
            .dashboard-subtitle {
                font-size: 1.1rem;
                opacity: 0.9;
                margin-bottom: 30px;
                max-width: 600px;
                margin-left: auto;
                margin-right: auto;
            }
            
            /* Features Section */
            .features-section {
                padding: 80px 0;
                background: white;
            }
            
            .feature-card {
                background: white;
                border-radius: 15px;
                padding: 30px;
                text-align: center;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                height: 100%;
                transition: all 0.3s ease;
                border: 1px solid rgba(0,0,0,0.05);
                margin-bottom: 30px;
            }
            
            .feature-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
                border-color: var(--primary-color);
            }
            
            .feature-icon {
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
            
            .feature-card h3 {
                font-size: 1.3rem;
                margin-bottom: 15px;
                color: var(--dark-color);
            }
            
            .feature-card p {
                font-size: 0.95rem;
                color: #6c757d;
                margin: 0;
            }
            
            /* Quick Stats */
            .quick-stats {
                background: var(--gradient-secondary);
                color: white;
                padding: 60px 0;
            }
            
            .stat-item {
                text-align: center;
                padding: 20px;
            }
            
            .stat-number {
                font-size: 2.5rem;
                font-weight: 700;
                color: #ffd166;
                margin-bottom: 5px;
                line-height: 1;
            }
            
            .stat-label {
                font-size: 0.9rem;
                opacity: 0.9;
                font-weight: 500;
            }
            
            /* Profile Modal */
            .profile-modal .modal-header {
                background: var(--gradient-primary);
                color: white;
                border-bottom: none;
            }
            
            .profile-modal .modal-content {
                border-radius: 15px;
                overflow: hidden;
                border: none;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            }
            
            .profile-details {
                padding: 20px;
            }
            
            .detail-row {
                display: flex;
                justify-content: space-between;
                padding: 15px 0;
                border-bottom: 1px solid #e9ecef;
            }
            
            .detail-row:last-child {
                border-bottom: none;
            }
            
            .detail-label {
                font-weight: 600;
                color: var(--primary-color);
            }
            
            .detail-value {
                color: #495057;
            }
            
            /* Back to Top Button */
            .back-to-top {
                position: fixed;
                bottom: 30px;
                right: 30px;
                width: 50px;
                height: 50px;
                background: var(--gradient-primary);
                color: white;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.5rem;
                cursor: pointer;
                box-shadow: 0 5px 20px rgba(67, 97, 238, 0.3);
                z-index: 1000;
                opacity: 0;
                visibility: hidden;
                transition: all 0.3s ease;
                border: none;
            }
            
            .back-to-top.show {
                opacity: 1;
                visibility: visible;
            }
            
            .back-to-top:hover {
                background: var(--gradient-secondary);
                transform: translateY(-5px);
            }
            
            /* Responsive Styles */
            @media (max-width: 991px) {
                .navbar-nav {
                    padding: 1rem 0;
                    text-align: center;
                }
                
                .nav-item {
                    margin: 5px 0;
                }
                
                .nav-item.active .nav-link::after {
                    display: none;
                }
                
                .logout-btn {
                    margin: 10px 0 0 0;
                    display: inline-flex;
                    justify-content: center;
                    max-width: 200px;
                    margin-left: auto;
                    margin-right: auto;
                }
                
                .dashboard-hero {
                    padding: 80px 0 40px;
                }
                
                .dashboard-title {
                    font-size: 2rem;
                }
                
                .welcome-card {
                    padding: 30px 20px;
                }
            }
            
            @media (max-width: 768px) {
                .navbar-brand {
                    font-size: 1.5rem;
                }
                
                .navbar-brand span {
                    font-size: 1.3rem;
                }
                
                .dashboard-title {
                    font-size: 1.8rem;
                }
                
                .dashboard-subtitle {
                    font-size: 1rem;
                }
                
                .features-section {
                    padding: 60px 0;
                }
                
                .feature-card {
                    padding: 20px;
                }
                
                .stat-number {
                    font-size: 2rem;
                }
                
                .back-to-top {
                    bottom: 20px;
                    right: 20px;
                    width: 45px;
                    height: 45px;
                }
            }
            
            @media (max-width: 576px) {
                .dashboard-hero {
                    padding: 60px 0 30px;
                }
                
                .dashboard-title {
                    font-size: 1.6rem;
                }
                
                .welcome-icon {
                    font-size: 3rem;
                }
                
                .feature-icon {
                    width: 60px;
                    height: 60px;
                    font-size: 1.5rem;
                }
            }
        </style>
    </head>
    <body>

        <%@include file="HomeNavBar.jsp" %>
        
        <!-- User Dashboard Hero Section -->
        <section class="dashboard-hero">
            <div class="container">
                <div class="welcome-card">
                    <div class="welcome-icon">
                        <i class="fas fa-user-graduate"></i>
                    </div>
                    <h1 class="dashboard-title">Welcome to Your Dashboard!</h1>
                    <p class="dashboard-subtitle">
                        Access thousands of study materials, track your learning progress, and collaborate with fellow learners on our platform.
                    </p>
                    <div class="mt-4">
                        <a href="user_view.jsp" class="btn btn-lg btn-warning font-weight-bold px-5 py-3" style="background: #ffd166; color: #333;">
                            <i class="fas fa-book-open mr-2"></i>Browse Notes
                        </a>
                    </div>
                </div>
            </div>
        </section>

        <!-- Profile Modal -->
        <div class="modal fade profile-modal" id="profile-Modal" tabindex="-1" role="dialog" aria-labelledby="profileModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="profileModalLabel">
                            <i class="fas fa-user-circle mr-2"></i>Profile Details
                        </h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true" style="color: white;">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="profile-details">
                            <%
                                try {
                                    String email = session.getAttribute("User").toString();
                                    DB.DBConnection db = new DB.DBConnection();
                                    db.pstmt = db.con.prepareStatement("SELECT id, NAME, email, gender, about, rdate FROM USER where email=?");
                                    db.pstmt.setString(1, email);
                                    db.rst = db.pstmt.executeQuery();
                                    if (db.rst.next()) {
                            %>
                            <div class="detail-row">
                                <span class="detail-label">User ID:</span>
                                <span class="detail-value"><%= db.rst.getInt(1) %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Full Name:</span>
                                <span class="detail-value"><%= db.rst.getString(2) %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Email Address:</span>
                                <span class="detail-value"><%= db.rst.getString(3) %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Gender:</span>
                                <span class="detail-value">
                                    <i class="fas fa-<%= db.rst.getString(4).equals("Male") ? "male" : "female" %> mr-1"></i>
                                    <%= db.rst.getString(4) %>
                                </span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">About:</span>
                                <span class="detail-value"><%= db.rst.getString(5) != null ? db.rst.getString(5) : "Not specified" %></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Member Since:</span>
                                <span class="detail-value">
                                    <i class="fas fa-calendar-alt mr-1"></i>
                                    <%= db.rst.getString(6) %>
                                </span>
                            </div>
                            <%
                                    }
                                } catch (Exception e) {
                                    e.printStackTrace();
                                }
                            %>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <a href="User_Logout" class="btn btn-danger">
                            <i class="fas fa-sign-out-alt mr-1"></i>Logout
                        </a>
                    </div>
                </div>
            </div>
        </div>
                        
                            <%@include file="Footer_Bar.jsp" %>

        <!-- Back to Top Button -->
        <button class="back-to-top" id="backToTop">
            <i class="fas fa-chevron-up"></i>
        </button>

        <!--Java Script-->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
        <script src="js/javascript.js" type="text/javascript"></script>
        
        <script>
            $(document).ready(function() {
                // Navbar scroll effect
                $(window).scroll(function() {
                    if ($(window).scrollTop() > 50) {
                        $('.primary-background').css({
                            'padding': '0.5rem 1rem',
                            'box-shadow': '0 6px 25px rgba(67, 97, 238, 0.4)'
                        });
                    } else {
                        $('.primary-background').css({
                            'padding': '0.8rem 1rem',
                            'box-shadow': '0 4px 20px rgba(67, 97, 238, 0.3)'
                        });
                    }
                    
                    // Back to top button
                    if ($(window).scrollTop() > 300) {
                        $('#backToTop').addClass('show');
                    } else {
                        $('#backToTop').removeClass('show');
                    }
                });
                
                // Back to top functionality
                $('#backToTop').on('click', function() {
                    $('html, body').animate({
                        scrollTop: 0
                    }, 800);
                    return false;
                });
                
                // Mobile menu close on click
                $('.navbar-nav>li>a').on('click', function(){
                    if($(window).width() < 992) {
                        $('.navbar-collapse').collapse('hide');
                    }
                });
                
                // Feature cards hover effect
                $('.feature-card').hover(
                    function() {
                        $(this).css('transform', 'translateY(-10px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Logout button confirmation
                $('.logout-btn').on('click', function(e) {
                    if(!confirm('Are you sure you want to logout?')) {
                        e.preventDefault();
                    }
                });
            });
        </script>
    </body>
</html>