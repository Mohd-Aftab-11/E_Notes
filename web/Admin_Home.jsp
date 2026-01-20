<%@page import="DB.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("Admin") == null)
    {
        response.sendRedirect("Admin_Login_Page.jsp");
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Dashboard - eNotes</title>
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
            }
            
            h1, h2, h3, h4, h5, h6 {
                font-family: 'Poppins', sans-serif;
                font-weight: 600;
            }
            
            /* Admin Dashboard Hero */
            .admin-hero {
                background: var(--gradient-primary);
                color: white;
                padding: 120px 0 80px;
                margin-top: -1px;
                text-align: center;
                position: relative;
                overflow: hidden;
            }
            
            .admin-hero::before {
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
            
            .admin-hero-content {
                position: relative;
                z-index: 2;
                max-width: 900px;
                margin: 0 auto;
            }
            
            .admin-badge {
                display: inline-block;
                background: rgba(76, 201, 240, 0.2);
                color: var(--accent-color);
                padding: 10px 25px;
                border-radius: 50px;
                font-size: 0.9rem;
                font-weight: 600;
                letter-spacing: 1px;
                margin-bottom: 25px;
                border: 1px solid rgba(76, 201, 240, 0.3);
                backdrop-filter: blur(10px);
            }
            
            .admin-title {
                font-size: 3rem;
                font-weight: 800;
                margin-bottom: 20px;
                line-height: 1.2;
            }
            
            .admin-subtitle {
                font-size: 1.2rem;
                opacity: 0.9;
                line-height: 1.7;
                margin-bottom: 40px;
                max-width: 700px;
                margin-left: auto;
                margin-right: auto;
            }
            
            /* Stats Section */
            .stats-section {
                padding: 80px 0;
                background: white;
                position: relative;
            }
            
            .stats-section::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: linear-gradient(135deg, rgba(67, 97, 238, 0.03) 0%, rgba(58, 12, 163, 0.03) 100%);
            }
            
            .section-title {
                text-align: center;
                margin-bottom: 60px;
                position: relative;
                z-index: 2;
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
            
            /* Stats Cards */
            .stats-grid {
                position: relative;
                z-index: 2;
            }
            
            .stat-card {
                background: white;
                border-radius: 15px;
                padding: 30px;
                text-align: center;
                box-shadow: var(--shadow);
                height: 100%;
                transition: var(--transition);
                border-top: 4px solid transparent;
                margin-bottom: 30px;
                position: relative;
                overflow: hidden;
            }
            
            .stat-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 4px;
                background: var(--gradient-primary);
            }
            
            .stat-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
            }
            
            .stat-icon {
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
                transition: var(--transition);
            }
            
            .stat-card:hover .stat-icon {
                background: var(--gradient-primary);
                color: white;
                transform: scale(1.1);
            }
            
            .stat-number {
                font-size: 2.5rem;
                font-weight: 700;
                color: var(--secondary-color);
                margin-bottom: 10px;
                line-height: 1;
            }
            
            .stat-label {
                font-size: 1rem;
                color: #6c757d;
                font-weight: 500;
            }
            
            /* Quick Actions */
            .actions-section {
                padding: 80px 0;
                background: var(--gradient-secondary);
                color: white;
                position: relative;
                overflow: hidden;
            }
            
            .actions-section::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-image: 
                    radial-gradient(circle at 20% 80%, rgba(255, 255, 255, 0.1) 0%, transparent 20%),
                    radial-gradient(circle at 80% 20%, rgba(255, 255, 255, 0.05) 0%, transparent 20%);
            }
            
            .action-card {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(10px);
                border-radius: 15px;
                padding: 30px;
                text-align: center;
                height: 100%;
                transition: var(--transition);
                border: 1px solid rgba(255, 255, 255, 0.2);
                margin-bottom: 30px;
            }
            
            .action-card:hover {
                background: rgba(255, 255, 255, 0.2);
                transform: translateY(-5px);
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
            }
            
            .action-icon {
                font-size: 2.5rem;
                margin-bottom: 20px;
                color: #ffd166;
            }
            
            .action-card h3 {
                font-size: 1.3rem;
                margin-bottom: 15px;
                color: white;
            }
            
            .action-card p {
                font-size: 0.95rem;
                opacity: 0.9;
                margin-bottom: 20px;
            }
            
            .btn-action {
                background: rgba(255, 255, 255, 0.9);
                color: var(--secondary-color);
                border: none;
                padding: 10px 25px;
                border-radius: 50px;
                font-weight: 600;
                font-size: 0.95rem;
                transition: var(--transition);
                display: inline-block;
                text-decoration: none;
            }
            
            .btn-action:hover {
                background: white;
                color: var(--secondary-color);
                transform: translateY(-2px);
                text-decoration: none;
            }
            
            /* Enhanced Profile Modal */
            .profile-modal .modal-content {
                border-radius: 15px;
                overflow: hidden;
                border: none;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            }
            
            .profile-modal .modal-header {
                background: var(--gradient-primary);
                color: white;
                border-bottom: none;
                padding: 25px 30px;
            }
            
            .profile-modal .modal-title {
                display: flex;
                align-items: center;
                font-size: 1.5rem;
                font-weight: 600;
            }
            
            .profile-modal .modal-title i {
                margin-right: 10px;
                font-size: 1.3rem;
            }
            
            .profile-modal .close {
                color: white;
                opacity: 0.8;
                text-shadow: none;
            }
            
            .profile-modal .close:hover {
                opacity: 1;
            }
            
            .profile-details {
                padding: 30px;
            }
            
            .detail-item {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 15px 0;
                border-bottom: 1px solid #e9ecef;
            }
            
            .detail-item:last-child {
                border-bottom: none;
            }
            
            .detail-label {
                font-weight: 600;
                color: var(--primary-color);
                display: flex;
                align-items: center;
            }
            
            .detail-label i {
                margin-right: 10px;
                width: 20px;
                text-align: center;
                color: #6c757d;
            }
            
            .detail-value {
                color: #495057;
                font-weight: 500;
            }
            
            .detail-value.badge-value {
                background: var(--gradient-primary);
                color: white;
                padding: 5px 15px;
                border-radius: 20px;
                font-size: 0.9rem;
                font-weight: 600;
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
                transition: var(--transition);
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
            
            /* ========== RESPONSIVE BREAKPOINTS ========== */
            
            @media (max-width: 992px) {
                .admin-hero {
                    padding: 100px 0 60px;
                }
                
                .admin-title {
                    font-size: 2.5rem;
                }
                
                .section-title h2 {
                    font-size: 2rem;
                }
                
                .stat-card {
                    padding: 25px;
                }
                
                .action-card {
                    padding: 25px;
                }
            }
            
            @media (max-width: 768px) {
                .admin-hero {
                    padding: 80px 0 40px;
                }
                
                .admin-title {
                    font-size: 2rem;
                }
                
                .admin-subtitle {
                    font-size: 1.1rem;
                }
                
                .stats-section,
                .actions-section {
                    padding: 60px 0;
                }
                
                .section-title h2 {
                    font-size: 1.8rem;
                }
                
                .section-title p {
                    font-size: 1rem;
                }
                
                .stat-number {
                    font-size: 2rem;
                }
                
                .action-icon {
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
                .admin-hero {
                    padding: 60px 0 30px;
                }
                
                .admin-title {
                    font-size: 1.8rem;
                }
                
                .admin-badge {
                    font-size: 0.8rem;
                    padding: 8px 20px;
                }
                
                .section-title h2 {
                    font-size: 1.6rem;
                }
                
                .stat-card {
                    padding: 20px;
                }
                
                .stat-icon {
                    width: 60px;
                    height: 60px;
                    font-size: 1.5rem;
                }
                
                .action-card {
                    padding: 20px;
                }
                
                .detail-item {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 5px;
                }
                
                .detail-value {
                    margin-left: 30px;
                }
            }
            
            @media (max-width: 400px) {
                .admin-title {
                    font-size: 1.6rem;
                }
                
                .admin-subtitle {
                    font-size: 1rem;
                }
                
                .section-title h2 {
                    font-size: 1.4rem;
                }
                
                .stat-number {
                    font-size: 1.8rem;
                }
            }
        </style>
    </head>
    <body>
        <%@include file="AdminNavbar.jsp" %>

        <!-- Admin Dashboard Hero -->
        <section class="admin-hero">
            <div class="container">
                <div class="admin-hero-content">
                    <div class="admin-badge">
                        <i class="fas fa-shield-alt mr-2"></i>ADMIN DASHBOARD
                    </div>
                    <h1 class="admin-title">Welcome to Admin Control Panel</h1>
                    <p class="admin-subtitle">
                        Manage users, monitor platform activity, and oversee the eNotes learning ecosystem from your comprehensive admin dashboard.
                    </p>
                </div>
            </div>
        </section>

        <!-- Stats Section -->
        <section class="stats-section">
            <div class="container">
                
                <div class="stats-grid">
                    <div class="row">
                        <%
                            DB.DBConnection db = new DB.DBConnection();
                            int totalUsers = 0;
                            int activeUsers = 0;
                            int totalNotes = 0;
                            int pendingNotes = 0;
                            
                            try {
                                // Get total users
                                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM USER");
                                db.rst = db.pstmt.executeQuery();
                                if(db.rst.next()) {
                                    totalUsers = db.rst.getInt(1);
                                }
                                
                                // Get active users (example: users registered in last 30 days)
                                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM USER WHERE rdate >= DATE_SUB(NOW(), INTERVAL 30 DAY)");
                                db.rst = db.pstmt.executeQuery();
                                if(db.rst.next()) {
                                    activeUsers = db.rst.getInt(1);
                                }
                                
                                // Get total notes
                                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM NOTES");
                                db.rst = db.pstmt.executeQuery();
                                if(db.rst.next()) {
                                    totalNotes = db.rst.getInt(1);
                                }
                                
                                // Get pending notes
                                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM NOTES WHERE status = 'pending'");
                                db.rst = db.pstmt.executeQuery();
                                if(db.rst.next()) {
                                    pendingNotes = db.rst.getInt(1);
                                }
                            } catch(Exception e) {
                                e.printStackTrace();
                            }
                        %>
                        
                        <div class="col-lg-3 col-md-6">
                            <div class="stat-card">
                                <div class="stat-icon">
                                    <i class="fas fa-users"></i>
                                </div>
                                <div class="stat-number"><%= totalUsers %></div>
                                <div class="stat-label">Total Users</div>
                            </div>
                        </div>
                        
                        <div class="col-lg-3 col-md-6">
                            <div class="stat-card">
                                <div class="stat-icon">
                                    <i class="fas fa-user-check"></i>
                                </div>
                                <div class="stat-number"><%= activeUsers %></div>
                                <div class="stat-label">Active Users</div>
                            </div>
                        </div>
                        
                        <div class="col-lg-3 col-md-6">
                            <div class="stat-card">
                                <div class="stat-icon">
                                    <i class="fas fa-book"></i>
                                </div>
                                <div class="stat-number"><%= totalNotes %></div>
                                <div class="stat-label">Total Notes</div>
                            </div>
                        </div>
                        
                        <div class="col-lg-3 col-md-6">
                            <div class="stat-card">
                                <div class="stat-icon">
                                    <i class="fas fa-clock"></i>
                                </div>
                                <div class="stat-number"><%= pendingNotes %></div>
                                <div class="stat-label">Pending Notes</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <%@include file="AdminFooter.jsp" %>

        <!-- Profile Modal -->
        <div class="modal fade profile-modal" id="profile-Modal" tabindex="-1" role="dialog" aria-labelledby="profileModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="profileModalLabel">
                            <i class="fas fa-user-shield"></i>Admin Profile
                        </h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="profile-details">
                            <%
                                try {
                                    String email = session.getAttribute("Admin").toString();
                                    DB.DBConnection dbProfile = new DB.DBConnection();
                                    dbProfile.pstmt = dbProfile.con.prepareStatement("SELECT id, NAME, email, gender, about, rdate FROM USER where email=?");
                                    dbProfile.pstmt.setString(1, email);
                                    dbProfile.rst = dbProfile.pstmt.executeQuery();
                                    if (dbProfile.rst.next()) {
                            %>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-id-card"></i>User ID
                                </span>
                                <span class="detail-value badge-value">#<%= dbProfile.rst.getInt(1) %></span>
                            </div>
                            
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-user"></i>Full Name
                                </span>
                                <span class="detail-value"><%= dbProfile.rst.getString(2) %></span>
                            </div>
                            
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-envelope"></i>Email Address
                                </span>
                                <span class="detail-value"><%= dbProfile.rst.getString(3) %></span>
                            </div>
                            
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-venus-mars"></i>Gender
                                </span>
                                <span class="detail-value">
                                    <i class="fas fa-<%= dbProfile.rst.getString(4).equals("Male") ? "male" : "female" %> mr-1"></i>
                                    <%= dbProfile.rst.getString(4) %>
                                </span>
                            </div>
                            
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-info-circle"></i>About
                                </span>
                                <span class="detail-value"><%= dbProfile.rst.getString(5) != null ? dbProfile.rst.getString(5) : "Not specified" %></span>
                            </div>
                            
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-calendar-check"></i>Registered On
                                </span>
                                <span class="detail-value"><%= dbProfile.rst.getString(6) %></span>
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
                        <a href="Admin_Logout" class="btn btn-danger">
                            <i class="fas fa-sign-out-alt mr-1"></i>Logout
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!--JavaScript-->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
        <script src="js/javascript.js" type="text/javascript"></script>
        
        <script>
            $(document).ready(function() {
                // Back to top functionality
                const backToTopBtn = $('#backToTop');
                
                $(window).scroll(function() {
                    if ($(window).scrollTop() > 300) {
                        backToTopBtn.addClass('show');
                    } else {
                        backToTopBtn.removeClass('show');
                    }
                });
                
                backToTopBtn.on('click', function() {
                    $('html, body').animate({
                        scrollTop: 0
                    }, 800);
                    return false;
                });
                
                // Stats cards hover effect
                $('.stat-card').hover(
                    function() {
                        $(this).css('transform', 'translateY(-10px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Action cards hover effect
                $('.action-card').hover(
                    function() {
                        $(this).css('transform', 'translateY(-5px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Logout confirmation
                $('.btn-danger[href*="Logout"]').on('click', function(e) {
                    if(!confirm('Are you sure you want to logout from admin panel?')) {
                        e.preventDefault();
                    }
                });
                
                // Button hover effects
                $('.btn-action').hover(
                    function() {
                        $(this).css('transform', 'translateY(-2px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
            });
        </script>
    </body>
</html>