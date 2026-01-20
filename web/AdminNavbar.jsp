<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fixed eNotes Navbar</title>
    
    <!-- Bootstrap 4 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Custom CSS -->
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
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            padding-top: 80px; /* Offset for fixed navbar */
            min-height: 100vh;
        }
        
        /* FIXED NAVBAR STYLES */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1030;
            background: var(--gradient-primary) !important;
            box-shadow: 0 4px 20px rgba(67, 97, 238, 0.3);
            transition: all 0.4s ease;
            padding: 0.8rem 1rem;
        }
        
        .navbar.scrolled {
            padding: 0.5rem 1rem;
            box-shadow: 0 6px 25px rgba(67, 97, 238, 0.4);
        }
        
        /* Enhanced Navbar Brand (LEFT SIDE) */
        .navbar-brand {
            font-weight: 800;
            font-size: 1.8rem;
            letter-spacing: 0.5px;
            color: white !important;
            display: flex;
            align-items: center;
            transition: all 0.3s ease;
            margin-right: 0;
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
        
        /* Navbar Container Layout */
        .navbar-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            width: 100%;
        }
        
        /* LEFT SIDE - eNotes Brand */
        .navbar-left {
            display: flex;
            align-items: center;
        }
        
        /* RIGHT SIDE - Navigation Items */
        .navbar-right {
            display: flex;
            align-items: center;
        }
        
        .navbar-nav {
            font-weight: 500;
            display: flex;
            align-items: center;
        }
        
        .nav-item {
            margin: 0 3px;
            position: relative;
        }
        
        .nav-link {
            color: rgba(255, 255, 255, 0.9) !important;
            padding: 0.6rem 0.9rem !important;
            border-radius: 8px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            white-space: nowrap;
            font-size: 0.95rem;
        }
        
        .nav-link span {
            margin-right: 6px;
            font-size: 1rem;
            min-width: 20px;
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
        
        /* Special Logout Button */
        .logout-item .nav-link {
            background: linear-gradient(135deg, #ff6b6b 0%, #ff4757 100%);
            color: white !important;
            font-weight: 600;
            margin-left: 5px;
            box-shadow: 0 4px 8px rgba(255, 71, 87, 0.3);
        }
        
        .logout-item .nav-link:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(255, 71, 87, 0.4);
        }
        
        /* Profile link styling */
        .profile-link {
            background: linear-gradient(135deg, #4cc9f0 0%, #4361ee 100%);
            color: white !important;
            margin-right: 5px;
        }
        
        .profile-link:hover {
            background: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%);
        }
        
        /* Mobile Toggle Button */
        .navbar-toggler {
            border: 2px solid rgba(255, 255, 255, 0.3);
            padding: 0.4rem 0.7rem;
            margin-left: 10px;
        }
        
        .navbar-toggler:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(255, 255, 255, 0.3);
        }
        
        .navbar-toggler-icon {
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' width='30' height='30' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255, 255, 255, 0.9%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
        }
        
        /* ========== RESPONSIVE DESIGN ========== */
        
        /* Large Desktop (?1200px) */
        @media (min-width: 1200px) {
            .nav-link {
                padding: 0.7rem 1.2rem !important;
                font-size: 1rem;
            }
            
            .nav-item {
                margin: 0 5px;
            }
        }
        
        /* Desktop (992px - 1199px) */
        @media (max-width: 1199px) and (min-width: 992px) {
            .nav-link {
                padding: 0.6rem 0.8rem !important;
                font-size: 0.9rem;
            }
            
            .nav-link span {
                font-size: 0.9rem;
                margin-right: 5px;
            }
        }
        
        /* Tablet Landscape (768px - 991px) */
        @media (max-width: 991px) and (min-width: 768px) {
            body {
                padding-top: 70px;
            }
            
            .navbar {
                padding: 0.6rem 0.8rem;
            }
            
            .navbar-brand {
                font-size: 1.6rem;
            }
            
            .navbar-brand span {
                font-size: 1.4rem;
            }
            
            .navbar-container {
                flex-direction: column;
                align-items: stretch;
            }
            
            .navbar-toggler {
                position: absolute;
                right: 0.8rem;
                top: 50%;
                transform: translateY(-50%);
            }
            
            .navbar-collapse {
                background: rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                margin-top: 10px;
                padding: 10px;
            }
            
            .navbar-nav {
                flex-direction: column;
                width: 100%;
            }
            
            .nav-item {
                margin: 3px 0;
                width: 100%;
            }
            
            .nav-link {
                padding: 0.8rem 1rem !important;
                justify-content: center;
            }
            
            .nav-item.active .nav-link::after {
                display: none;
            }
        }
        
        /* Mobile (576px - 767px) */
        @media (max-width: 767px) and (min-width: 576px) {
            body {
                padding-top: 70px;
            }
            
            .navbar {
                padding: 0.6rem 0.8rem;
            }
            
            .navbar-brand {
                font-size: 1.5rem;
            }
            
            .navbar-brand span {
                font-size: 1.3rem;
                margin-right: 8px;
            }
            
            .navbar-toggler {
                padding: 0.3rem 0.5rem;
                margin-left: 5px;
            }
            
            .navbar-collapse {
                background: rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                margin-top: 10px;
                padding: 10px;
            }
            
            .navbar-nav {
                flex-direction: column;
                width: 100%;
            }
            
            .nav-item {
                margin: 3px 0;
                width: 100%;
            }
            
            .nav-link {
                padding: 0.7rem 0.9rem !important;
                justify-content: center;
                font-size: 0.9rem;
            }
            
            .nav-link span {
                font-size: 0.9rem;
                margin-right: 6px;
            }
            
            .nav-item.active .nav-link::after {
                display: none;
            }
        }
        
        /* Small Mobile (< 576px) */
        @media (max-width: 575px) {
            body {
                padding-top: 65px;
            }
            
            .navbar {
                padding: 0.5rem 0.6rem;
            }
            
            .navbar-brand {
                font-size: 1.4rem;
            }
            
            .navbar-brand span {
                font-size: 1.2rem;
                margin-right: 6px;
            }
            
            .navbar-toggler {
                padding: 0.25rem 0.4rem;
                border-width: 1px;
                margin-left: 3px;
            }
            
            .navbar-collapse {
                background: rgba(0, 0, 0, 0.1);
                border-radius: 8px;
                margin-top: 8px;
                padding: 8px;
            }
            
            .navbar-nav {
                flex-direction: column;
                width: 100%;
            }
            
            .nav-item {
                margin: 2px 0;
                width: 100%;
            }
            
            .nav-link {
                padding: 0.6rem 0.8rem !important;
                justify-content: center;
                font-size: 0.85rem;
                border-radius: 6px;
            }
            
            .nav-link span {
                font-size: 0.85rem;
                margin-right: 5px;
                min-width: 18px;
            }
            
            .nav-item.active .nav-link::after {
                display: none;
            }
            
            .navbar.scrolled {
                padding: 0.4rem 0.6rem;
            }
        }
        
        /* Extra Small Mobile (< 400px) */
        @media (max-width: 399px) {
            .navbar-brand {
                font-size: 1.2rem;
            }
            
            .navbar-brand span {
                font-size: 1.1rem;
                margin-right: 4px;
            }
            
            .nav-link {
                padding: 0.5rem 0.6rem !important;
                font-size: 0.8rem;
            }
            
            .nav-link span {
                font-size: 0.8rem;
                margin-right: 4px;
            }
        }
        
        /* Demo Content Styles */
        .demo-content {
            max-width: 1200px;
            margin: 30px auto;
            padding: 20px;
        }
        
        .responsive-test {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
        }
        
        .screen-size {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        
        .size-box {
            background: var(--gradient-primary);
            color: white;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            margin: 5px;
            flex: 1;
            min-width: 120px;
        }
        
        .size-box i {
            font-size: 1.5rem;
            margin-bottom: 10px;
            display: block;
        }
        
        .nav-instructions {
            background: linear-gradient(135deg, #ffd166 0%, #ffb347 100%);
            padding: 15px;
            border-radius: 10px;
            margin: 20px 0;
            box-shadow: 0 5px 15px rgba(255, 179, 71, 0.2);
        }
    </style>
</head>
<body>
    <!-- FIXED NAVBAR WITH LEFT-RIGHT LAYOUT -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <div class="navbar-container">
                <!-- LEFT SIDE: eNotes Brand -->
                <div class="navbar-left">
                    <a class="navbar-brand" href="index.jsp">
                        <span class="fa fa-certificate"></span> e Notes
                    </a>
                </div>
                
                <!-- RIGHT SIDE: Navigation Items -->
                <div class="navbar-right">
                    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    
                    <div class="collapse navbar-collapse" id="navbarContent">
                        <ul class="navbar-nav ml-auto">
                            <li class="nav-item active">
                                <a class="nav-link" href="Admin_Home.jsp">
                                    <span class="fa fa-home"></span> Home
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="Add_notes.jsp">
                                    <span class="fa fa-upload"></span> Upload
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="View_Notes.jsp">
                                    <span class="fa fa-eye"></span> View Notes
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="View_user.jsp">
                                    <span class="fa fa-users"></span> Users
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="View_Post.jsp">
                                    <span class="fa fa-comments"></span> Feedback
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link profile-link" href="#!" data-toggle="modal" data-target="#profile-Modal">
                                    <span class="fa fa-user-circle"></span> Profile
                                </a>
                            </li>
                            <li class="nav-item logout-item">
                                <a class="nav-link" href="Admin_Logout">
                                    <span class="fa fa-sign-out-alt"></span> Logout
                                </a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </nav>
    
    <!-- Bootstrap JS and Dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
    
    <!-- Custom JavaScript -->
    <script>
        $(document).ready(function() {
            // Scroll effect for navbar
            $(window).scroll(function() {
                if ($(window).scrollTop() > 50) {
                    $('.navbar').addClass('scrolled');
                } else {
                    $('.navbar').removeClass('scrolled');
                }
            });
            
            // Initialize scroll effect on page load
            if ($(window).scrollTop() > 50) {
                $('.navbar').addClass('scrolled');
            }
            
            // Set active nav item based on current page
            function setActiveNavItem() {
                // Remove all active classes first
                $('.nav-item').removeClass('active');
                
                // Get current page URL
                const currentPage = window.location.pathname.split("/").pop();
                
                // Add active class to appropriate nav item
                $('.nav-link').each(function() {
                    const linkHref = $(this).attr('href');
                    if (linkHref === currentPage) {
                        $(this).closest('.nav-item').addClass('active');
                        return false; // Exit loop after finding match
                    }
                });
                
                // If no active class found, default to Home
                if ($('.nav-item.active').length === 0) {
                    $('.nav-link[href="Admin_Home.jsp"]').closest('.nav-item').addClass('active');
                }
            }
            
            // Call function on page load
            setActiveNavItem();
            
            // Mobile menu close on click
            $('.navbar-nav>li>a').on('click', function(){
                if($(window).width() < 992) {
                    $('.navbar-collapse').collapse('hide');
                }
            });
            
            // Add click effect to nav links
            $('.nav-link').on('click', function() {
                $(this).addClass('clicked');
                setTimeout(() => {
                    $(this).removeClass('clicked');
                }, 300);
            });
            
            // Window resize handling
            let resizeTimer;
            $(window).resize(function() {
                clearTimeout(resizeTimer);
                resizeTimer = setTimeout(function() {
                    // Re-apply active state on resize
                    setActiveNavItem();
                }, 250);
            });
        });
    </script>
</body>
</html>