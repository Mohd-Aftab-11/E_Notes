<%@page import="java.text.SimpleDateFormat" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage Users | eNotes Admin</title>
        <!--CSS File-->
        <link href="CSS/styles.css" rel="stylesheet" type="text/css"/>
        <!-- Bootstrap 4 -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
        <!-- Font Awesome 6 -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        
        <style>
            :root {
                --primary-color: #4361ee;
                --secondary-color: #3a0ca3;
                --accent-color: #4cc9f0;
                --success-color: #06d6a0;
                --warning-color: #ffd166;
                --danger-color: #ef476f;
                --gradient-primary: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%);
            }
            
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(135deg, #f5f7ff 0%, #eef1ff 100%);
                min-height: 100vh;
                padding-top: 80px;
            }
            
            /* Page Header */
            .page-header {
                background: var(--gradient-primary);
                color: white;
                padding: 40px 0;
                margin-bottom: 30px;
                position: relative;
                overflow: hidden;
            }
            
            .page-header::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: radial-gradient(circle at 20% 30%, rgba(255, 255, 255, 0.1) 0%, transparent 20%);
            }
            
            .header-content {
                position: relative;
                z-index: 2;
            }
            
            .header-badge {
                display: inline-block;
                background: rgba(76, 201, 240, 0.2);
                color: var(--accent-color);
                padding: 8px 20px;
                border-radius: 50px;
                font-size: 0.9rem;
                font-weight: 600;
                margin-bottom: 15px;
                border: 1px solid rgba(76, 201, 240, 0.3);
            }
            
            .page-title {
                font-size: 2.2rem;
                font-weight: 700;
                margin-bottom: 10px;
            }
            
            .page-subtitle {
                font-size: 1.1rem;
                opacity: 0.9;
            }
            
            /* Stats Cards */
            .stats-container {
                margin-bottom: 30px;
            }
            
            .stat-card {
                background: white;
                border-radius: 12px;
                padding: 20px;
                text-align: center;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
                margin-bottom: 20px;
                border-top: 4px solid var(--primary-color);
                transition: transform 0.3s ease;
            }
            
            .stat-card:hover {
                transform: translateY(-5px);
            }
            
            .stat-icon {
                width: 50px;
                height: 50px;
                background: rgba(67, 97, 238, 0.1);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 15px;
                color: var(--primary-color);
                font-size: 1.3rem;
            }
            
            .stat-number {
                font-size: 2rem;
                font-weight: 700;
                color: var(--secondary-color);
                margin-bottom: 5px;
            }
            
            .stat-label {
                font-size: 0.9rem;
                color: #6c757d;
                font-weight: 500;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
            
            /* Enhanced Table Container */
            .table-container {
                background: white;
                border-radius: 15px;
                overflow: hidden;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                margin-bottom: 40px;
                position: relative;
            }
            
            .table-header {
                background: var(--gradient-primary);
                color: white;
                padding: 20px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                flex-wrap: wrap;
                gap: 15px;
            }
            
            .table-title {
                font-size: 1.3rem;
                font-weight: 600;
                margin: 0;
            }
            
            .table-controls {
                display: flex;
                align-items: center;
                gap: 10px;
            }
            
            .search-box {
                position: relative;
            }
            
            .search-input {
                padding: 8px 35px 8px 12px;
                border: 2px solid rgba(255, 255, 255, 0.2);
                border-radius: 25px;
                background: rgba(255, 255, 255, 0.1);
                color: white;
                font-size: 0.9rem;
                transition: all 0.3s ease;
                width: 200px;
            }
            
            .search-input:focus {
                outline: none;
                border-color: white;
                background: rgba(255, 255, 255, 0.15);
                width: 250px;
            }
            
            .search-input::placeholder {
                color: rgba(255, 255, 255, 0.7);
            }
            
            .search-btn {
                position: absolute;
                right: 10px;
                top: 50%;
                transform: translateY(-50%);
                background: none;
                border: none;
                color: rgba(255, 255, 255, 0.7);
                cursor: pointer;
            }
            
            /* Enhanced Table Styles */
            .table {
                margin: 0;
                border-collapse: separate;
                border-spacing: 0;
            }
            
            .table thead th {
                background: #f8f9ff;
                color: var(--secondary-color);
                font-weight: 600;
                padding: 15px;
                border: none;
                border-bottom: 2px solid #eef1ff;
                white-space: nowrap;
                position: sticky;
                top: 0;
                z-index: 10;
            }
            
            .table tbody tr {
                transition: all 0.2s ease;
                border-bottom: 1px solid #f0f0f0;
            }
            
            .table tbody tr:hover {
                background: #f8f9ff;
                transform: translateY(-2px);
                box-shadow: 0 3px 10px rgba(0, 0, 0, 0.05);
            }
            
            .table td {
                padding: 12px 15px;
                vertical-align: middle;
                border-top: none;
            }
            
            /* User ID Cell */
            .id-cell {
                font-weight: 600;
                color: var(--primary-color);
                font-family: 'Courier New', monospace;
            }
            
            /* User Name Cell */
            .name-cell {
                display: flex;
                align-items: center;
                gap: 10px;
                font-weight: 500;
            }
            
            .user-avatar {
                width: 35px;
                height: 35px;
                background: var(--gradient-primary);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-weight: 600;
                font-size: 0.9rem;
            }
            
            /* Email Cell */
            .email-cell {
                color: var(--primary-color);
                font-weight: 500;
                word-break: break-word;
            }
            
            /* Gender Cell */
            .gender-cell {
                display: inline-block;
                padding: 5px 12px;
                border-radius: 15px;
                font-size: 0.85rem;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
            
            .gender-male {
                background: rgba(76, 201, 240, 0.1);
                color: var(--accent-color);
                border: 1px solid rgba(76, 201, 240, 0.3);
            }
            
            .gender-female {
                background: rgba(239, 71, 111, 0.1);
                color: var(--danger-color);
                border: 1px solid rgba(239, 71, 111, 0.3);
            }
            
            /* About Cell */
            .about-cell {
                max-width: 200px;
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
                color: #666;
            }
            
            /* Date Cell */
            .date-cell {
                color: #666;
                font-size: 0.9rem;
            }
            
            /* Action Buttons */
            .action-buttons {
                display: flex;
                gap: 8px;
                justify-content: flex-end;
            }
            
            .action-btn {
                width: 32px;
                height: 32px;
                border-radius: 50%;
                border: none;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: all 0.2s ease;
                font-size: 0.9rem;
            }
            
            .btn-view {
                background: rgba(76, 201, 240, 0.1);
                color: var(--accent-color);
            }
            
            .btn-view:hover {
                background: var(--accent-color);
                color: white;
                transform: scale(1.1);
            }
            
            .btn-edit {
                background: rgba(255, 209, 102, 0.1);
                color: var(--warning-color);
            }
            
            .btn-edit:hover {
                background: var(--warning-color);
                color: white;
                transform: scale(1.1);
            }
            
            .btn-delete {
                background: rgba(239, 71, 111, 0.1);
                color: var(--danger-color);
            }
            
            .btn-delete:hover {
                background: var(--danger-color);
                color: white;
                transform: scale(1.1);
            }
            
            /* Empty State */
            .empty-state {
                text-align: center;
                padding: 50px 20px;
            }
            
            .empty-icon {
                font-size: 3rem;
                color: #e0e0e0;
                margin-bottom: 15px;
            }
            
            .empty-state h4 {
                color: #6c757d;
                margin-bottom: 10px;
            }
            
            .empty-state p {
                color: #adb5bd;
            }
            
            /* Back to Top */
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
                text-decoration: none !important;
            }
            
            .back-to-top.show {
                opacity: 1;
                visibility: visible;
            }
            
            .back-to-top:hover {
                background: var(--secondary-color);
                transform: translateY(-5px);
            }
            
            /* Pagination */
            .pagination-container {
                display: flex;
                justify-content: center;
                margin-top: 30px;
            }
            
            .pagination .page-link {
                border: none;
                color: var(--primary-color);
                padding: 8px 15px;
                margin: 0 3px;
                border-radius: 8px;
                font-weight: 600;
                transition: all 0.3s ease;
            }
            
            .pagination .page-item.active .page-link {
                background: var(--gradient-primary);
                color: white;
                box-shadow: 0 4px 10px rgba(67, 97, 238, 0.3);
            }
            
            .pagination .page-link:hover {
                background: rgba(67, 97, 238, 0.1);
            }
            
            /* ========== RESPONSIVE DESIGN ========== */
            
            @media (max-width: 1200px) {
                .table-container {
                    overflow-x: auto;
                }
                
                .table {
                    min-width: 1000px;
                }
            }
            
            @media (max-width: 992px) {
                body {
                    padding-top: 70px;
                }
                
                .page-header {
                    padding: 30px 0;
                }
                
                .page-title {
                    font-size: 1.8rem;
                }
                
                .page-subtitle {
                    font-size: 1rem;
                }
                
                .header-badge {
                    font-size: 0.8rem;
                    padding: 6px 15px;
                }
                
                .table-header {
                    padding: 15px;
                    flex-direction: column;
                    align-items: stretch;
                }
                
                .table-title {
                    text-align: center;
                }
                
                .search-input {
                    width: 100%;
                }
                
                .search-input:focus {
                    width: 100%;
                }
            }
            
            @media (max-width: 768px) {
                .page-title {
                    font-size: 1.6rem;
                }
                
                .stat-number {
                    font-size: 1.6rem;
                }
                
                .stat-icon {
                    width: 40px;
                    height: 40px;
                    font-size: 1.1rem;
                }
                
                .table thead th {
                    padding: 12px 10px;
                    font-size: 0.9rem;
                }
                
                .table td {
                    padding: 10px;
                    font-size: 0.9rem;
                }
                
                .user-avatar {
                    width: 30px;
                    height: 30px;
                    font-size: 0.8rem;
                }
                
                .action-btn {
                    width: 28px;
                    height: 28px;
                    font-size: 0.8rem;
                }
                
                .back-to-top {
                    bottom: 20px;
                    right: 20px;
                    width: 45px;
                    height: 45px;
                    font-size: 1.3rem;
                }
            }
            
            @media (max-width: 576px) {
                body {
                    padding-top: 65px;
                }
                
                .page-header {
                    padding: 20px 0;
                    margin-bottom: 20px;
                }
                
                .page-title {
                    font-size: 1.4rem;
                }
                
                .page-subtitle {
                    font-size: 0.9rem;
                }
                
                .stats-container {
                    margin-bottom: 20px;
                }
                
                .stat-card {
                    padding: 15px;
                }
                
                .stat-number {
                    font-size: 1.4rem;
                }
                
                .stat-label {
                    font-size: 0.8rem;
                }
                
                .table-container {
                    margin-bottom: 30px;
                    border-radius: 12px;
                }
                
                .empty-state {
                    padding: 40px 15px;
                }
                
                .empty-icon {
                    font-size: 2.5rem;
                }
                
                .back-to-top {
                    bottom: 15px;
                    right: 15px;
                    width: 40px;
                    height: 40px;
                    font-size: 1.2rem;
                }
            }
            
            @media (max-width: 400px) {
                .page-title {
                    font-size: 1.3rem;
                }
                
                .table-title {
                    font-size: 1.1rem;
                }
                
                .action-buttons {
                    gap: 5px;
                }
                
                .action-btn {
                    width: 26px;
                    height: 26px;
                }
            }
        </style>
    </head>
    <body>

        <%@include file="AdminNavbar.jsp" %>
        
        <!-- Page Header -->
        <div class="page-header">
            <div class="container">
                <div class="header-content">
                    <div class="header-badge">
                        <i class="fas fa-users mr-2"></i>USER MANAGEMENT
                    </div>
                    <h1 class="page-title">All Registered Users</h1>
                    <p class="page-subtitle">View and manage all user accounts in the system</p>
                </div>
            </div>
        </div>
        
        <%
            DB.DBConnection db = new DB.DBConnection();
            int totalUsers = 0;
            int maleUsers = 0;
            int femaleUsers = 0;
            
            try {
                // Get total users count
                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM user");
                db.rst = db.pstmt.executeQuery();
                if(db.rst.next()) {
                    totalUsers = db.rst.getInt(1);
                }
                
                // Get male users count
                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM user WHERE gender = 'Male'");
                db.rst = db.pstmt.executeQuery();
                if(db.rst.next()) {
                    maleUsers = db.rst.getInt(1);
                }
                
                // Get female users count
                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM user WHERE gender = 'Female'");
                db.rst = db.pstmt.executeQuery();
                if(db.rst.next()) {
                    femaleUsers = db.rst.getInt(1);
                }
            } catch(Exception e) {
                e.printStackTrace();
            }
        %>
        
        <!-- Stats Section -->
        <div class="container">
            <div class="row stats-container">
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="stat-number"><%= totalUsers %></div>
                        <div class="stat-label">Total Users</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-male"></i>
                        </div>
                        <div class="stat-number"><%= maleUsers %></div>
                        <div class="stat-label">Male Users</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-female"></i>
                        </div>
                        <div class="stat-number"><%= femaleUsers %></div>
                        <div class="stat-label">Female Users</div>
                    </div>
                </div>
            </div>
            
            <!-- Users Table -->
            <div class="table-container">
                <div class="table-header">
                    <h3 class="table-title">User Database</h3>
                    <div class="table-controls">
                        <div class="search-box">
                            <input type="text" class="search-input" placeholder="Search users..." id="searchInput">
                            <button class="search-btn">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </div>
                </div>
                
                <div class="table-responsive">
                    <table class="table">
                        <thead>
                            <tr>
                                <th scope="col">#</th>
                                <th scope="col">ID</th>
                                <th scope="col">Name</th>
                                <th scope="col">Email</th>
                                <th scope="col">Gender</th>
                                <th scope="col">About</th>
                                <th scope="col">Date</th>
                                <th scope="col">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                try {
                                    db.pstmt = db.con.prepareStatement("select * from user order by name");
                                    db.rst = db.pstmt.executeQuery();
                                    int count = 1;
                                    boolean hasUsers = false;
                                    
                                    while (db.rst.next()) {
                                        hasUsers = true;
                                        String id = db.rst.getString(1);
                                        String name = db.rst.getString(2);
                                        String email = db.rst.getString(3);
                                        String gender = db.rst.getString(5);
                                        String about = db.rst.getString(6);
                                        String date = db.rst.getString(7);
                                        
                                        // Get user initials for avatar
                                        String[] nameParts = name.split(" ");
                                        String initials = "";
                                        if (nameParts.length > 0) {
                                            initials += nameParts[0].substring(0, 1).toUpperCase();
                                            if (nameParts.length > 1) {
                                                initials += nameParts[nameParts.length - 1].substring(0, 1).toUpperCase();
                                            }
                                        }
                                        
                                        // Format date
                                        String formattedDate = date;
                                        try {
                                            SimpleDateFormat inputFormat = new SimpleDateFormat("yyyy-MM-dd");
                                            SimpleDateFormat outputFormat = new SimpleDateFormat("MMM dd, yyyy");
                                            formattedDate = outputFormat.format(inputFormat.parse(date));
                                        } catch(Exception e) {
                                            // Keep original format if parsing fails
                                        }
                            %>
                            
                            <tr>
                                <td><strong>#<%= count %></strong></td>
                                <td class="id-cell">#<%= id %></td>
                                <td>
                                    <div class="name-cell">
                                        <div class="user-avatar" id="avatar<%= count %>">
                                            <%= initials %>
                                        </div>
                                        <span><%= name %></span>
                                    </div>
                                </td>
                                <td class="email-cell">
                                    <i class="fas fa-envelope mr-1"></i> <%= email %>
                                </td>
                                <td>
                                    <span class="gender-cell gender-<%= gender.toLowerCase() %>">
                                        <i class="fas fa-<%= gender.equalsIgnoreCase("Male") ? "male" : "female" %> mr-1"></i>
                                        <%= gender %>
                                    </span>
                                </td>
                                <td class="about-cell" title="<%= about != null ? about : "No information provided" %>">
                                    <%= about != null && !about.isEmpty() ? (about.length() > 30 ? about.substring(0, 30) + "..." : about) : "—" %>
                                </td>
                                <td class="date-cell">
                                    <i class="far fa-calendar mr-1"></i> <%= formattedDate %>
                                </td>
                                <td>
                                    <div class="action-buttons">
                                        <button class="action-btn btn-view" title="View Profile" onclick="viewUser(<%= count %>, '<%= name %>', '<%= email %>', '<%= gender %>', '<%= about != null ? about : "No information provided" %>', '<%= formattedDate %>')">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                        <button class="action-btn btn-edit" title="Edit User" onclick="editUser(<%= count %>, '<%= name %>')">
                                            <i class="fas fa-edit"></i>
                                        </button>
                                        <button class="action-btn btn-delete" title="Delete User" onclick="deleteUser(<%= count %>, '<%= name %>')">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                            
                            <script>
                                // Generate random color for avatar
                                setTimeout(function() {
                                    const colors = ['#4361ee', '#3a0ca3', '#7209b7', '#4cc9f0', '#06d6a0'];
                                    const randomColor = colors[Math.floor(Math.random() * colors.length)];
                                    const avatar = document.getElementById('avatar<%= count %>');
                                    if (avatar) {
                                        avatar.style.background = `linear-gradient(135deg, ${randomColor} 0%, ${randomColor}80 100%)`;
                                    }
                                }, 100);
                            </script>
                            
                            <%
                                        count++;
                                    }
                                    
                                    if (!hasUsers) {
                            %>
                            
                            <tr>
                                <td colspan="8">
                                    <div class="empty-state">
                                        <div class="empty-icon">
                                            <i class="fas fa-users"></i>
                                        </div>
                                        <h4>No Users Found</h4>
                                        <p>No users are registered in the system yet.</p>
                                    </div>
                                </td>
                            </tr>
                            
                            <%
                                    }
                                } catch (Exception e) {
                                    e.printStackTrace();
                            %>
                            
                            <tr>
                                <td colspan="8">
                                    <div class="empty-state">
                                        <div class="empty-icon">
                                            <i class="fas fa-exclamation-circle"></i>
                                        </div>
                                        <h4>Error Loading Users</h4>
                                        <p>Please try again later.</p>
                                    </div>
                                </td>
                            </tr>
                            
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
            
        </div>

                            <%@include file="AdminFooter.jsp" %>

        <!-- JavaScript -->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
        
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
                
                // Search functionality
                $('#searchInput').on('keyup', function() {
                    const searchTerm = $(this).val().toLowerCase().trim();
                    
                    $('tbody tr').each(function() {
                        const rowText = $(this).text().toLowerCase();
                        if (rowText.includes(searchTerm) || searchTerm === '') {
                            $(this).show();
                        } else {
                            $(this).hide();
                        }
                    });
                });
                
                // Row hover effect
                $('tbody tr').hover(
                    function() {
                        $(this).css('transform', 'translateY(-2px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Action button effects
                $('.action-btn').hover(
                    function() {
                        $(this).css('transform', 'scale(1.1)');
                    },
                    function() {
                        $(this).css('transform', 'scale(1)');
                    }
                );
            });
            
            // View user function
            function viewUser(count, name, email, gender, about, date) {
                const modalHtml = `
                    <div class="modal fade" id="userModal" tabindex="-1" role="dialog">
                        <div class="modal-dialog modal-dialog-centered" role="document">
                            <div class="modal-content">
                                <div class="modal-header" style="background: var(--gradient-primary); color: white;">
                                    <h5 class="modal-title">
                                        <i class="fas fa-user mr-2"></i>User Profile #${count}
                                    </h5>
                                    <button type="button" class="close text-white" data-dismiss="modal">
                                        <span>&times;</span>
                                    </button>
                                </div>
                                <div class="modal-body">
                                    <div class="text-center mb-4">
                                    <div class="user-avatar mx-auto" style="width: 70px; height: 70px; font-size: 1.5rem;"> 

                                        </div>
                                        <h4 class="mt-3 mb-1">${name}</h4>
                                        <p class="text-muted"><i class="fas fa-envelope mr-1"></i> ${email}</p>
                                    </div>
                                    
                                    <div class="row">
                                        <div class="col-6 mb-3">
                                            <h6><i class="fas fa-venus-mars mr-2"></i>Gender:</h6>
                                            <p><strong>${gender}</strong></p>
                                        </div>
                                        <div class="col-6 mb-3">
                                            <h6><i class="far fa-calendar mr-2"></i>Joined:</h6>
                                            <p><strong>${date}</strong></p>
                                        </div>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <h6><i class="fas fa-info-circle mr-2"></i>About:</h6>
                                        <div style="background: #f8f9ff; padding: 15px; border-radius: 8px; border-left: 4px solid var(--primary-color);">
                                            <p class="mb-0">${about}</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                                    <a href="mailto:${email}" class="btn btn-primary">
                                        <i class="fas fa-envelope mr-1"></i> Send Email
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                `;
                
                // Remove existing modal
                $('#userModal').remove();
                
                // Add new modal
                $('body').append(modalHtml);
                
                // Show modal
                $('#userModal').modal('show');
                
                // Set random color for avatar in modal
                setTimeout(() => {
                    const colors = ['#4361ee', '#3a0ca3', '#7209b7', '#4cc9f0', '#06d6a0'];
                    const randomColor = colors[Math.floor(Math.random() * colors.length)];
                    $('#userModal .user-avatar').css('background', `linear-gradient(135deg, ${randomColor} 0%, ${randomColor}80 100%)`);
                }, 100);
            }
            
            // Edit user function
            function editUser(count, name) {
                if (confirm(`Edit user #${count}: ${name}?`)) {
                    // In real application, this would open an edit form
                    alert(`Edit functionality for ${name} would open here.`);
                }
            }
            
            // Delete user function
            function deleteUser(count, name) {
                if (confirm(`Are you sure you want to delete user #${count}:\n${name}?`)) {
                    // In real application, this would make an API call
                    alert(`User ${name} has been deleted.`);
                }
            }
        </script>
    </body>
</html>