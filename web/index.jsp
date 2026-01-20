<!DOCTYPE html>
<html lang="en">
<head>
    <title>e Notes - Digital Learning Platform</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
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
            min-height: -5vh;
            display: flex;
            align-items: center;
            padding: 45px 0 60px;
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
        
        /* Features Section */
        .features-section {
            padding: 80px 0;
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
        
        .feature-card {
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
        
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
            border-top: 3px solid var(--primary-color);
        }
        
        .feature-card-icon {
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
        
        /* About Section */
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
            background: url('https://images.unsplash.com/photo-1516321318423-f06f85e504b3?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80') center/cover;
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
        
        /* How It Works Section */
        .how-it-works {
            padding: 80px 0;
            background: white;
        }
        
        .step-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 40px;
        }
        
        .step-item {
            text-align: center;
            padding: 0 20px;
            position: relative;
            flex: 1;
            max-width: 300px;
        }
        
        .step-number {
            width: 60px;
            height: 60px;
            background: var(--gradient-primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            font-weight: 700;
            margin: 0 auto 20px;
            box-shadow: var(--shadow);
        }
        
        .step-item h4 {
            font-size: 1.2rem;
            margin-bottom: 10px;
            color: var(--secondary-color);
        }
        
        .step-item p {
            color: #6c757d;
            font-size: 0.95rem;
        }
        
        .step-connector {
            height: 2px;
            background: #e9ecef;
            flex: 1;
            max-width: 100px;
            margin: 0 10px;
        }
        
        /* CTA Section */
        .cta-section {
            background: var(--gradient-primary);
            color: white;
            padding: 80px 0;
            text-align: center;
        }
        
        .cta-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 20px;
        }
        
        .cta-description {
            font-size: 1.1rem;
            max-width: 700px;
            margin: 0 auto 40px;
            opacity: 0.9;
        }
        
        /* Footer */
        .footer {
            background: #1a1a2e;
            color: white;
            padding: 60px 0 30px;
        }
        
        .footer h5 {
            font-size: 1.2rem;
            margin-bottom: 25px;
            color: white;
        }
        
        .footer-links {
            list-style: none;
            padding: 0;
        }
        
        .footer-links li {
            margin-bottom: 12px;
        }
        
        .footer-links a {
            color: rgba(255, 255, 255, 0.7);
            text-decoration: none;
            transition: var(--transition);
        }
        
        .footer-links a:hover {
            color: var(--accent-color);
            padding-left: 5px;
        }
        
        .social-icons {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }
        
        .social-icons a {
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.2rem;
            transition: var(--transition);
        }
        
        .social-icons a:hover {
            background: var(--primary-color);
            transform: translateY(-3px);
        }
        
        .copyright {
            margin-top: 50px;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            text-align: center;
            color: rgba(255, 255, 255, 0.6);
            font-size: 0.9rem;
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
            
            .step-container {
                flex-direction: column;
            }
            
            .step-connector {
                width: 2px;
                height: 30px;
                margin: 10px 0;
            }
            
            .features-grid {
                grid-template-columns: 1fr;
            }
            
            .cta-title {
                font-size: 2rem;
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
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    
    <%@include file="Nav_Bar.jsp" %>
    
    <!-- Hero Section -->
    <section class="hero-section" id="home">
            <div class="hero-content">
                <div class="hero-badge">
                    <i class="fas fa-rocket mr-2"></i>TRANSFORMING EDUCATION
                </div>
                <h1 class="hero-title">Revolutionizing Digital Learning with eNotes</h1>
                <p class="hero-description">
                    eNotes is a comprehensive digital learning platform designed to empower students, educators, and lifelong learners. 
                    Access thousands of expertly curated study materials, interactive courses, and collaborative tools?all in one place. 
                    Join over 100,000 learners who are transforming their education experience with our innovative platform.
                </p>
                <div class="hero-buttons">
                    <a href="#features" class="btn btn-primary">
                        <i class="fas fa-play-circle mr-2"></i>Start Learning Free
                    </a>
                    <a href="#about" class="btn btn-outline">
                        <i class="fas fa-info-circle mr-2"></i>Learn More
                    </a>
                </div>
            </div>
    </section>
    
    <!-- Features Section -->
    <section class="features-section" id="features">
        <div class="container">
            <div class="section-title">
                <h2>Why eNotes is Different</h2>
                <p>Our platform combines cutting-edge technology with pedagogical expertise to deliver an unparalleled learning experience</p>
            </div>
            
            <div class="row">
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-card-icon">
                            <i class="fas fa-brain"></i>
                        </div>
                        <h3>AI-Powered Learning</h3>
                        <p>Our intelligent platform adapts to your learning style and pace, providing personalized recommendations and study paths.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-card-icon">
                            <i class="fas fa-users-cog"></i>
                        </div>
                        <h3>Collaborative Environment</h3>
                        <p>Join study groups, participate in discussions, and collaborate with peers from around the world in real-time.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-card-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h3>Progress Analytics</h3>
                        <p>Track your learning journey with detailed insights, performance metrics, and achievement badges.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-card-icon">
                            <i class="fas fa-mobile-alt"></i>
                        </div>
                        <h3>Mobile First Design</h3>
                        <p>Access your notes and courses anytime, anywhere with our responsive mobile and desktop applications.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-card-icon">
                            <i class="fas fa-graduation-cap"></i>
                        </div>
                        <h3>Expert-Curated Content</h3>
                        <p>All study materials are created and verified by subject matter experts and experienced educators.</p>
                    </div>
                </div>
                
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <div class="feature-card-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <h3>Secure Platform</h3>
                        <p>Your data and progress are protected with enterprise-grade security and privacy controls.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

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
                        <h5>Our Mission</h5>
                        <h2>Democratizing Quality Education</h2>
                        <p>Founded in 2020, eNotes emerged from a simple idea: quality education should be accessible to everyone, regardless of geographical or financial barriers. We believe that technology can bridge the gap between learners and knowledge.</p>
                        <p>Our team of educators, developers, and designers work tirelessly to create an engaging, effective, and inclusive learning environment that empowers students to reach their full potential.</p>
                        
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
                        
                        <a href="#contact" class="btn btn-primary mt-4">Join Our Community</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- How It Works Section -->
    <section class="how-it-works" id="how-it-works">
        <div class="container">
            <div class="section-title">
                <h2>How eNotes Works</h2>
                <p>Get started in just three simple steps and transform your learning experience</p>
            </div>
            
            <div class="step-container">
                <div class="step-item">
                    <div class="step-number">1</div>
                    <h4>Sign Up & Explore</h4>
                    <p>Create your free account and browse through thousands of study materials across various subjects.</p>
                </div>
                
                <div class="step-connector"></div>
                
                <div class="step-item">
                    <div class="step-number">2</div>
                    <h4>Personalize Your Learning</h4>
                    <p>Our AI analyzes your goals and learning style to recommend the perfect study path for you.</p>
                </div>
                
                <div class="step-connector"></div>
                
                <div class="step-item">
                    <div class="step-number">3</div>
                    <h4>Learn & Grow</h4>
                    <p>Access interactive content, track your progress, and collaborate with peers to enhance your understanding.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
        <div class="container">
            <h2 class="cta-title">Ready to Transform Your Learning Journey?</h2>
            <p class="cta-description">
                Join thousands of successful learners who have already discovered the power of eNotes. 
                Start your free trial today and experience the future of education.
            </p>
            <a href="Sign_Up.jsp" class="btn btn-primary" style="background: white; color: var(--primary-color); padding: 15px 40px; font-size: 1.1rem;">
                <i class="fas fa-user-plus mr-2"></i>Create Free Account
            </a>
        </div>
    </section>
    
    <%@include file="Footer_Bar.jsp" %>
    
    <!-- JavaScript -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>

    <!-- Enhanced JavaScript -->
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
            
            // Prevent FOUC (Flash of Unstyled Content)
            $('body').css('visibility', 'visible');
        });
    </script>
</body>
</html>