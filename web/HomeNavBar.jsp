<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enhanced eNotes Navbar</title>
    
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
            min-height: 150vh; /* For demonstration */
        }
        
        .primary-background {
            background: var(--gradient-primary) !important;
            box-shadow: 0 4px 20px rgba(67, 97, 238, 0.3);
            transition: all 0.4s ease;
            padding: 0.8rem 1rem;
        }
        
        /* Enhanced Navbar */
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
        
        .navbar-nav {
            font-weight: 500;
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
        
        /* Dropdown Styling */
        .dropdown-menu {
            background: white;
            border: none;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            overflow: hidden;
            margin-top: 10px !important;
            animation: fadeIn 0.3s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .dropdown-item {
            padding: 0.8rem 1.5rem;
            color: var(--dark-color);
            font-weight: 500;
            transition: all 0.2s ease;
            border-left: 3px solid transparent;
        }
        
        .dropdown-item:hover {
            background-color: rgba(67, 97, 238, 0.1);
            color: var(--primary-color);
            border-left: 3px solid var(--primary-color);
            padding-left: 1.8rem;
        }
        
        .dropdown-divider {
            margin: 0.3rem 0;
        }
        
        /* Special Sign Up Button */
        .nav-item:last-child .nav-link {
            background: linear-gradient(135deg, #ffd166 0%, #ffb347 100%);
            color: #333 !important;
            font-weight: 600;
            margin-left: 10px;
            box-shadow: 0 4px 12px rgba(255, 179, 71, 0.4);
        }
        
        .nav-item:last-child .nav-link:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(255, 179, 71, 0.5);
            color: #000 !important;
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
        
        /* Mobile Responsiveness */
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
            
            .dropdown-menu {
                text-align: center;
                box-shadow: none;
                background-color: rgba(255, 255, 255, 0.1);
                border: 1px solid rgba(255, 255, 255, 0.1);
            }
            
            .dropdown-item {
                color: rgba(255, 255, 255, 0.9);
            }
            
            .dropdown-item:hover {
                color: white;
                background-color: rgba(255, 255, 255, 0.2);
            }
            
            .nav-item:last-child .nav-link {
                margin: 10px 0 0 0;
                display: inline-flex;
                justify-content: center;
                max-width: 200px;
                margin-left: auto;
                margin-right: auto;
            }
        }
        
        @media (max-width: 576px) {
            .navbar-brand {
                font-size: 1.5rem;
            }
            
            .navbar-brand span {
                font-size: 1.3rem;
            }
        }
        
        /* Demo Content Styling */
        .demo-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        .demo-title {
            text-align: center;
            margin-bottom: 2rem;
            color: var(--secondary-color);
        }
        
        .responsive-test {
            background: white;
            border-radius: 10px;
            padding: 2rem;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 2rem;
        }
        
        .screen-size {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid #eee;
        }
        
        .size-box {
            background: var(--gradient-primary);
            color: white;
            padding: 1rem;
            border-radius: 8px;
            text-align: center;
            margin: 0.5rem;
            flex: 1;
            min-width: 150px;
        }
        
        .size-box i {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
            display: block;
        }
    </style>
</head>
<body>
    <!-- Enhanced Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark primary-background fixed-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <span class="fas fa-certificate"></span> e Notes
            </a>
                
<div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item active">
                            <a class="nav-link" href="User_Home.jsp">
                                <span class="fas fa-home"></span> Home 
                                <span class="sr-only">(current)</span>
                            </a>
                        </li>
                        
                        <li class="nav-item">
                            <a class="nav-link" href="contact.jsp">
                                <span class="fas fa-envelope"></span> Feedback
                            </a>
                        </li>
                        
                        <li class="nav-item">
                            <a class="nav-link" href="user_view.jsp">
                                <span class="fas fa-eye"></span> View Notes
                            </a>
                        </li>
                        
                        <li class="nav-item">
                            <a class="nav-link" href="#!" data-toggle="modal" data-target="#profile-Modal">
                                <span class="fas fa-user-circle"></span> Profile
                            </a>
                        </li>
                        
                        <li class="nav-item">
                            <a class="nav-link logout-btn" href="User_Logout">
                                <span class="fas fa-sign-out-alt"></span> Logout
                            </a>
                        </li>
                    </ul>
                </div>
        </div>
    </nav>
    
    <!-- Bootstrap JS and Dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
    
    <!-- Custom JavaScript for Enhanced Interactions -->
    <script>
        // Add active class to nav items based on current page
        $(document).ready(function() {
            // Remove all active classes first
            $('.nav-item').removeClass('active');
            
            // Get current page URL
            const currentPage = window.location.pathname.split("/").pop();
            
            // Add active class to appropriate nav item
            $('.nav-link').each(function() {
                const linkHref = $(this).attr('href');
                if (linkHref === currentPage) {
                    $(this).closest('.nav-item').addClass('active');
                }
            });
            
            // If no active class found, default to Home
            if ($('.nav-item.active').length === 0) {
                $('.nav-link[href="index.jsp"]').closest('.nav-item').addClass('active');
            }
            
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
            });
            
            // Dropdown hover for desktop
            if ($(window).width() > 991) {
                $('.dropdown').hover(
                    function() {
                        $(this).find('.dropdown-menu').stop(true, true).delay(100).fadeIn(300);
                    },
                    function() {
                        $(this).find('.dropdown-menu').stop(true, true).delay(100).fadeOut(300);
                    }
                );
            }
            
            // Mobile menu close on click
            $('.navbar-nav>li>a').on('click', function(){
                if($(window).width() < 992) {
                    $('.navbar-collapse').collapse('hide');
                }
            });
        });
    </script>
</body>
</html>