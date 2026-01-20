<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fixed Copyright Footer</title>
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3a0ca3;
            --accent-color: #4cc9f0;
            --dark-bg: #1a1a2e;
            --light-text: #ecf0f1;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
            min-height: 100vh;
            padding-bottom: 60px; /* Space for fixed footer */
        }
        
        /* Demo Content */
        .demo-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        .demo-card {
            background: white;
            border-radius: 12px;
            padding: 2.5rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
        }
        
        /* Main Footer (Normal) */
        .footer {
            background-color: #2c3e50;
            color: var(--light-text);
            padding: 2rem 0;
            margin-top: 3rem;
        }
        
        .footer-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
        }
        
        .footer-logo {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .footer-logo i {
            color: var(--accent-color);
        }
        
        .footer-about {
            font-size: 0.95rem;
            opacity: 0.9;
            margin-bottom: 1.5rem;
            line-height: 1.6;
        }
        
        .social-links {
            display: flex;
            gap: 1rem;
        }
        
        .social-link {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
            transition: all 0.3s ease;
        }
        
        .social-link:hover {
            background-color: var(--primary-color);
            transform: translateY(-3px);
        }
        
        .footer-heading {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            position: relative;
            padding-bottom: 0.5rem;
        }
        
        .footer-heading::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 40px;
            height: 2px;
            background-color: var(--accent-color);
        }
        
        .footer-links {
            list-style: none;
        }
        
        .footer-link-item {
            margin-bottom: 0.8rem;
        }
        
        .footer-link {
            color: rgba(255, 255, 255, 0.85);
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .footer-link:hover {
            color: white;
            padding-left: 5px;
        }
        
        .footer-link i {
            font-size: 0.7rem;
            color: var(--accent-color);
        }
        
        /* FIXED COPYRIGHT FOOTER */
        .fixed-copyright-footer {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background: rgba(26, 26, 46, 0.95);
            color: var(--light-text);
            z-index: 1000;
            box-shadow: 0 -2px 15px rgba(0, 0, 0, 0.2);
            backdrop-filter: blur(10px);
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .copyright-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0.8rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .copyright-text {
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.9);
        }
        
        .copyright-text a {
            color: var(--accent-color);
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        
        .copyright-text a:hover {
            color: white;
            text-decoration: underline;
        }
        
        .current-date {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            font-size: 0.9rem;
            color: var(--accent-color);
            background: rgba(255, 255, 255, 0.08);
            padding: 0.5rem 1rem;
            border-radius: 20px;
            border: 1px solid rgba(76, 201, 240, 0.2);
        }
        
        .current-date i {
            font-size: 0.9rem;
        }
        
        /* Responsive Styles */
        @media (max-width: 992px) {
            .footer-container {
                grid-template-columns: repeat(2, 1fr);
                gap: 1.5rem;
                padding: 0 1.5rem;
            }
            
            .copyright-container {
                padding: 0.7rem 1.5rem;
            }
        }
        
        @media (max-width: 768px) {
            .footer {
                padding: 2.5rem 0;
            }
            
            .footer-container {
                grid-template-columns: 1fr;
                text-align: center;
                gap: 2rem;
            }
            
            .footer-col:first-child {
                display: flex;
                flex-direction: column;
                align-items: center;
            }
            
            .social-links {
                justify-content: center;
            }
            
            .footer-heading::after {
                left: 50%;
                transform: translateX(-50%);
            }
            
            .footer-links {
                display: flex;
                flex-direction: column;
                align-items: center;
            }
            
            .copyright-container {
                flex-direction: column;
                text-align: center;
                gap: 0.8rem;
                padding: 0.6rem 1rem;
            }
            
            .copyright-text, .current-date {
                width: 100%;
                justify-content: center;
            }
            
            body {
                padding-bottom: 100px; /* More space for stacked footer */
            }
        }
        
        @media (max-width: 576px) {
            .footer {
                padding: 2rem 1rem;
            }
            
            .footer-container {
                padding: 0 1rem;
                gap: 1.5rem;
            }
            
            .footer-logo {
                font-size: 1.3rem;
            }
            
            .footer-about {
                font-size: 0.9rem;
            }
            
            .social-link {
                width: 36px;
                height: 36px;
            }
            
            .footer-heading {
                font-size: 1rem;
                margin-bottom: 1rem;
            }
            
            .footer-link {
                font-size: 0.9rem;
            }
            
            .copyright-text {
                font-size: 0.85rem;
            }
            
            .current-date {
                font-size: 0.85rem;
                padding: 0.4rem 0.8rem;
            }
            
            .copyright-container {
                padding: 0.5rem 1rem;
            }
            
            body {
                padding-bottom: 110px;
            }
        }
        
        @media (max-width: 400px) {
            .footer-logo {
                font-size: 1.2rem;
            }
            
            .social-link {
                width: 34px;
                height: 34px;
            }
            
            .current-date {
                font-size: 0.8rem;
                flex-direction: column;
                gap: 0.3rem;
                padding: 0.5rem;
            }
            
            .copyright-text {
                font-size: 0.8rem;
                line-height: 1.4;
            }
            
            body {
                padding-bottom: 120px;
            }
        }
        
        @media (max-width: 320px) {
            .footer {
                padding: 1.5rem 0.8rem;
            }
            
            .footer-container {
                padding: 0 0.8rem;
            }
            
            .copyright-container {
                padding: 0.4rem 0.8rem;
            }
            
            .current-date {
                font-size: 0.75rem;
            }
        }
    </style>
</head>
<body>
    <!-- Main Footer (Scrolls Normally) -->
    <footer class="footer">
        <div class="footer-container">
            <div class="footer-col">
                <div class="footer-logo">
                    <i class="fas fa-graduation-cap"></i> E Notes
                </div>
                <p class="footer-about">
                    The official portal of E Notes, providing access to academic resources, course information.
                </p>
                <div class="social-links">
                    <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            
            <div class="footer-col">
                <h4 class="footer-heading">Quick Links</h4>
                <ul class="footer-links">
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> Academic Calendar
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> Notes Catalog
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> Student Handbook
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> --------
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> ---------
                        </a>
                    </li>
                </ul>
            </div>
            
            <div class="footer-col">
                <h4 class="footer-heading">Resources</h4>
                <ul class="footer-links">
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> E-Library
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> E-Resources
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> Research Resources
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-chevron-right"></i> -------
                        </a>
                    </li>
                </ul>
            </div>
            
            <div class="footer-col">
                <h4 class="footer-heading">Contact</h4>
                <ul class="footer-links">
                    <li class="footer-link-item">
                        <a href="tel:8800146567" class="footer-link">
                            <i class="fas fa-phone"></i> +91 6306289501
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="mailto:ma.aftab2003@gmail.com" class="footer-link">
                            <i class="fas fa-envelope"></i> ma.aftab2003@gmail.com
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link">
                            <i class="fas fa-map-marker-alt"></i> Sitapur(261001), Uttar Pradesh, India
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </footer>
    
    <!-- FIXED Copyright Footer (Always at Bottom) -->
    <footer class="fixed-copyright-footer">
        <div class="copyright-container">
            <!-- Left: Copyright -->
            <div class="copyright-text">
                &copy; <span id="currentYear"></span> 
                <a href="Admin_Login_Page.jsp">E Notes</a>. All rights reserved.
            </div>
            
            <!-- Right: Current Date -->
            <div class="current-date">
                <i class="fas fa-calendar-alt"></i>
                <span id="currentDate"></span>
            </div>
        </div>
    </footer>

    <!-- JavaScript -->
    <script>
        // Set current year
        document.getElementById('currentYear').textContent = new Date().getFullYear();
        
        // Format and set current date
        function updateDate() {
            const now = new Date();
            const options = { 
                weekday: 'short', 
                year: 'numeric', 
                month: 'short', 
                day: 'numeric',
                hour: '2-digit',
                minute: '2-digit'
            };
            document.getElementById('currentDate').textContent = now.toLocaleDateString('en-US', options);
        }
        
        // Initial date update
        updateDate();
        
        // Update date every minute
        setInterval(updateDate, 60000);
        
        // Demo functionality for links
        document.querySelectorAll('.footer-link, .social-link').forEach(link => {
            link.addEventListener('click', function(e) {
                if (this.getAttribute('href') === '') {
                    e.preventDefault();
                    const text = this.textContent.trim() || this.querySelector('i').className;
                    alert(`[Demo] ${text} clicked`);
                }
            });
        });
        
        // Add smooth scrolling for demo links
        document.querySelectorAll('a[href^=""]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                if (this.getAttribute('href') === '#') {
                    return;
                }
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    window.scrollTo({
                        top: target.offsetTop - 20,
                        behavior: 'smooth'
                    });
                }
            });
        });
    </script>
</body>
</html>