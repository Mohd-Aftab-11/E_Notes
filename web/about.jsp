<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title>e Notes - Digital Learning Platform</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="Free HTML Templates" name="keywords">
    <meta content="Free HTML Templates" name="description">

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
        }
        
        h1, h2, h3, h4, h5, h6 {
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
        }
        
        /* Hero Section with Background Image */
        .hero-section {
            background: 
                linear-gradient(rgba(67, 97, 238, 0.85), rgba(58, 12, 163, 0.9)),
                url('https://images.unsplash.com/photo-1523050854058-8df90110c9f1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: white;
            min-height: 80vh;
            display: flex;
            align-items: center;
            padding: 100px 0 60px;
            position: relative;
            overflow: hidden;
        }
        
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: 
                radial-gradient(circle at 10% 20%, rgba(255, 255, 255, 0.1) 0%, transparent 20%),
                radial-gradient(circle at 90% 80%, rgba(255, 255, 255, 0.05) 0%, transparent 20%);
        }
        
        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 800px;
            margin: 0 auto;
            text-align: center;
        }
        
        .hero-badge {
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
        
        .hero-title {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 20px;
            line-height: 1.2;
        }
        
        .hero-description {
            font-size: 1.1rem;
            margin-bottom: 30px;
            opacity: 0.95;
            line-height: 1.7;
        }
        
        .btn-primary {
            background: white;
            color: var(--primary-color);
            border: none;
            padding: 12px 35px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 1rem;
            transition: var(--transition);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
            display: inline-block;
            margin: 5px;
        }
        
        .btn-primary:hover {
            background: var(--accent-color);
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            text-decoration: none;
        }
        
        .btn-outline {
            background: transparent;
            color: white;
            border: 2px solid white;
            padding: 10px 30px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 1rem;
            transition: var(--transition);
            display: inline-block;
            margin: 5px;
        }
        
        .btn-outline:hover {
            background: white;
            color: var(--primary-color);
            transform: translateY(-3px);
            text-decoration: none;
        }
        
        .stats-container {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 30px;
            margin-top: 50px;
        }
        
        .stat-item {
            text-align: center;
            padding: 20px;
            min-width: 150px;
        }
        
        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--accent-color);
            margin-bottom: 5px;
            line-height: 1;
        }
        
        .stat-label {
            font-size: 0.9rem;
            opacity: 0.9;
            font-weight: 500;
        }
        
        /* About Section - Updated to match new design */
        .about-section {
            background: var(--gradient-light);
            position: relative;
            overflow: hidden;
            padding: 80px 0;
        }
        
        .about-section::before {
            content: '';
            position: absolute;
            top: -100px;
            right: -100px;
            width: 250px;
            height: 250px;
            background: radial-gradient(circle, rgba(67, 97, 238, 0.1) 0%, transparent 70%);
            border-radius: 50%;
        }
        
        .about-visual {
            position: relative;
            border-radius: 12px;
            overflow: hidden;
            height: 400px;
            box-shadow: var(--shadow);
            background: url('img/about.jpg') center/cover;
        }
        
        .about-visual-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(to right, rgba(67, 97, 238, 0.2), rgba(58, 12, 163, 0.2));
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .about-icon {
            font-size: 5rem;
            color: white;
            opacity: 0.9;
        }
        
        .about-content h2 {
            font-size: 2rem;
            color: var(--secondary-color);
            margin-bottom: 20px;
        }
        
        .about-content h5 {
            color: var(--primary-color);
            font-weight: 600;
            letter-spacing: 2px;
            margin-bottom: 15px;
            font-size: 0.9rem;
            text-transform: uppercase;
        }
        
        .about-content p {
            color: #555;
            margin-bottom: 20px;
            font-size: 1.05rem;
            line-height: 1.7;
        }
        
        .features-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-top: 30px;
        }
        
        .feature-item {
            display: flex;
            align-items: flex-start;
            gap: 15px;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            transition: var(--transition);
        }
        
        .feature-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }
        
        .feature-icon {
            width: 50px;
            height: 50px;
            background: rgba(67, 97, 238, 0.1);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary-color);
            font-size: 1.2rem;
            flex-shrink: 0;
        }
        
        .feature-text h4 {
            font-size: 1.1rem;
            margin-bottom: 5px;
            color: var(--dark-color);
        }
        
        .feature-text p {
            font-size: 0.9rem;
            color: #6c757d;
            margin-bottom: 0;
        }
        
        /* ========== RESPONSIVE BREAKPOINTS ========== */
        
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2rem;
            }
            
            .hero-description {
                font-size: 1rem;
            }
            
            .section-title h2 {
                font-size: 1.8rem;
            }
            
            .stats-container {
                gap: 15px;
            }
            
            .stat-item {
                min-width: 120px;
                padding: 15px;
            }
            
            .stat-number {
                font-size: 2rem;
            }
            
            .features-grid {
                grid-template-columns: 1fr;
            }
            
            .about-visual {
                height: 300px;
            }
        }
        
        @media (max-width: 576px) {
            .hero-title {
                font-size: 1.8rem;
            }
            
            .btn-primary, .btn-outline {
                display: block;
                width: 100%;
                margin: 10px 0;
            }
            
            .stat-item {
                min-width: 100px;
            }
            
            .feature-card {
                padding: 20px;
            }
            
            .about-visual {
                height: 250px;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <%@include file="Nav_Bar.jsp" %>

    <!-- About Section -->
    <section class="about-section" id="about">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 mb-5 mb-lg-0">
                    <div class="about-visual">
                        <div class="about-visual-overlay">
                            <i class="fas fa-lightbulb about-icon"></i>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="about-content">
                        <h5 class="text-uppercase mb-3" style="letter-spacing: 2px;">About Us</h5>
                        <h2>Innovative Way To Learn</h2>
                        <p>eNotes is a revolutionary digital learning platform designed to transform how students access and engage with educational content. We believe that quality education should be accessible to everyone, anywhere.</p>
                        <p>Our platform combines cutting-edge technology with pedagogical expertise to create an immersive learning experience that adapts to your individual needs and learning style.</p>
                        
                        <div class="features-grid">
                            <div class="feature-item">
                                <div class="feature-icon">
                                    <i class="fas fa-globe-americas"></i>
                                </div>
                                <div class="feature-text">
                                    <h4>Global Community</h4>
                                    <p>Connect with learners from 150+ countries</p>
                                </div>
                            </div>
                            <div class="feature-item">
                                <div class="feature-icon">
                                    <i class="fas fa-award"></i>
                                </div>
                                <div class="feature-text">
                                    <h4>Award Winning</h4>
                                    <p>Recognized as top EdTech platform 2023</p>
                                </div>
                            </div>
                            <div class="feature-item">
                                <div class="feature-icon">
                                    <i class="fas fa-handshake"></i>
                                </div>
                                <div class="feature-text">
                                    <h4>University Partnerships</h4>
                                    <p>Collaborations with 50+ institutions</p>
                                </div>
                            </div>
                            <div class="feature-item">
                                <div class="feature-icon">
                                    <i class="fas fa-infinity"></i>
                                </div>
                                <div class="feature-text">
                                    <h4>Lifetime Access</h4>
                                    <p>Learn at your own pace forever</p>
                                </div>
                            </div>
                        </div>
                        
                        <a href="" class="btn btn-primary mt-4">Learn More</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <%@include file="Footer_Bar.jsp" %>

    <!-- JavaScript - Keeping your original JS files -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>

    <script src="js/javascript.js" type="text/javascript"></script>
    
    <!-- Additional JavaScript for new features -->
    <script>
        $(document).ready(function() {
            // Smooth scrolling for anchor links
            $('a[href^="#"]').on('click', function(e) {
                if ($(this).attr('href') === '#') {
                    return;
                }
                
                e.preventDefault();
                const target = $(this.hash);
                if (target.length) {
                    $('html, body').animate({
                        scrollTop: target.offset().top - 80
                    }, 800);
                    
                    // Close mobile menu if open
                    $('.navbar-collapse').collapse('hide');
                }
            });
            
            // Add hover effect to buttons
            $('.btn-primary, .btn-outline').hover(
                function() {
                    $(this).css('transform', 'translateY(-3px)');
                },
                function() {
                    $(this).css('transform', 'translateY(0)');
                }
            );
            
            // Navbar scroll effect
            $(window).on('scroll', function() {
                if ($(window).scrollTop() > 50) {
                    $('.navbar').addClass('shadow');
                } else {
                    $('.navbar').removeClass('shadow');
                }
            });
            
            // Animate stats counter
            function animateStats() {
                $('.stat-number').each(function() {
                    const $this = $(this);
                    const target = parseInt($this.text().replace('+', ''));
                    
                    if (isNaN(target)) return;
                    
                    $({ count: 0 }).animate({ count: target }, {
                        duration: 2000,
                        easing: 'swing',
                        step: function() {
                            $this.text(Math.floor(this.count) + '+');
                        }
                    });
                });
            }
            
            // Trigger stats animation when in viewport
            function checkStatsVisibility() {
                const statsSection = $('.hero-section');
                const windowHeight = $(window).height();
                const scrollTop = $(window).scrollTop();
                const sectionTop = statsSection.offset().top;
                
                if (scrollTop + windowHeight > sectionTop + 100) {
                    animateStats();
                    // Remove the scroll listener after animation triggers
                    $(window).off('scroll', checkStatsVisibility);
                }
            }
            
            // Initial check for stats animation
            checkStatsVisibility();
            $(window).on('scroll', checkStatsVisibility);
        });
    </script>
</body>
</html>