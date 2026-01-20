<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Notes - Admin Dashboard - eNotes</title>
        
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
            
            /* Hero Section */
            .upload-hero {
                background: var(--gradient-secondary);
                color: white;
                padding: 100px 0 60px;
                text-align: center;
                position: relative;
                overflow: hidden;
            }
            
            .upload-hero::before {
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
            
            .hero-content {
                position: relative;
                z-index: 2;
                max-width: 800px;
                margin: 0 auto;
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
                opacity: 0.9;
                line-height: 1.7;
            }
            
            /* Upload Form Section */
            .upload-section {
                padding: 80px 0;
            }
            
            .upload-card {
                background: white;
                border-radius: 20px;
                overflow: hidden;
                box-shadow: var(--shadow);
                transition: var(--transition);
                border: 1px solid rgba(67, 97, 238, 0.1);
            }
            
            .upload-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
            }
            
            .card-header {
                background: var(--gradient-primary);
                color: white;
                border-bottom: none;
                padding: 25px 30px;
                text-align: center;
            }
            
            .card-header i {
                font-size: 2.5rem;
                margin-bottom: 15px;
                color: var(--accent-color);
            }
            
            .card-header h3 {
                font-size: 1.8rem;
                font-weight: 700;
                margin-bottom: 5px;
            }
            
            .card-header p {
                opacity: 0.9;
                font-size: 1rem;
            }
            
            .card-body {
                padding: 30px;
            }
            
            /* Form Styles */
            .form-group {
                margin-bottom: 25px;
            }
            
            .form-label {
                font-weight: 600;
                color: var(--secondary-color);
                margin-bottom: 8px;
                display: flex;
                align-items: center;
                gap: 8px;
            }
            
            .form-label i {
                color: var(--primary-color);
            }
            
            .form-control {
                border: 2px solid #e9ecef;
                border-radius: 10px;
                padding: 12px 15px;
                font-size: 1rem;
                transition: var(--transition);
            }
            
            .form-control:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.2);
            }
            
            .form-control-file {
                padding: 10px;
                border: 2px dashed var(--primary-color);
                border-radius: 10px;
                background: rgba(67, 97, 238, 0.05);
                transition: var(--transition);
                cursor: pointer;
            }
            
            .form-control-file:hover {
                background: rgba(67, 97, 238, 0.1);
            }
            
            .form-control-file::-webkit-file-upload-button {
                background: var(--primary-color);
                color: white;
                border: none;
                padding: 8px 15px;
                border-radius: 6px;
                margin-right: 15px;
                cursor: pointer;
                transition: var(--transition);
            }
            
            .form-control-file::-webkit-file-upload-button:hover {
                background: var(--secondary-color);
            }
            
            textarea.form-control {
                min-height: 150px;
                resize: vertical;
            }
            
            /* Loading Animation */
            .loader {
                text-align: center;
                padding: 20px;
            }
            
            .loader i {
                font-size: 2rem;
                color: var(--primary-color);
                animation: spin 1s linear infinite;
            }
            
            @keyframes spin {
                0% { transform: rotate(0deg); }
                100% { transform: rotate(360deg); }
            }
            
            /* Submit Button */
            .submit-btn {
                background: var(--gradient-primary);
                color: white;
                border: none;
                padding: 15px 30px;
                border-radius: 10px;
                font-size: 1.1rem;
                font-weight: 600;
                cursor: pointer;
                transition: var(--transition);
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 10px;
                width: 100%;
                margin-top: 20px;
            }
            
            .submit-btn:hover {
                background: var(--gradient-secondary);
                transform: translateY(-3px);
                box-shadow: 0 10px 20px rgba(67, 97, 238, 0.3);
            }
            
            .submit-btn:disabled {
                opacity: 0.7;
                cursor: not-allowed;
            }
            
            /* File Info */
            .file-info {
                background: rgba(76, 201, 240, 0.1);
                border-left: 4px solid var(--accent-color);
                padding: 15px;
                border-radius: 8px;
                margin-top: 10px;
                display: none;
            }
            
            .file-info.show {
                display: block;
            }
            
            .file-info p {
                margin: 0;
                font-size: 0.9rem;
                color: var(--secondary-color);
                display: flex;
                align-items: center;
                gap: 8px;
            }
            
            /* Quick Tips */
            .quick-tips {
                background: rgba(67, 97, 238, 0.05);
                border-radius: 15px;
                padding: 20px;
                margin-top: 30px;
                border: 2px solid rgba(67, 97, 238, 0.1);
            }
            
            .tips-title {
                color: var(--secondary-color);
                font-weight: 600;
                margin-bottom: 15px;
                display: flex;
                align-items: center;
                gap: 10px;
            }
            
            .tips-list {
                list-style: none;
                padding: 0;
            }
            
            .tips-list li {
                padding: 8px 0;
                color: #666;
                display: flex;
                align-items: flex-start;
                gap: 10px;
            }
            
            .tips-list li i {
                color: var(--primary-color);
                margin-top: 3px;
            }
            
            /* Responsive Design */
            @media (max-width: 992px) {
                .upload-hero {
                    padding: 80px 0 40px;
                }
                
                .hero-title {
                    font-size: 2rem;
                }
                
                .upload-section {
                    padding: 60px 0;
                }
                
                .card-header {
                    padding: 20px;
                }
                
                .card-body {
                    padding: 25px;
                }
            }
            
            @media (max-width: 768px) {
                .upload-hero {
                    padding: 60px 0 30px;
                }
                
                .hero-title {
                    font-size: 1.8rem;
                }
                
                .hero-description {
                    font-size: 1rem;
                }
                
                .upload-section {
                    padding: 40px 0;
                }
                
                .upload-card {
                    margin: 0 15px;
                }
            }
            
            @media (max-width: 576px) {
                .hero-title {
                    font-size: 1.6rem;
                }
                
                .card-header h3 {
                    font-size: 1.5rem;
                }
                
                .card-header i {
                    font-size: 2rem;
                }
                
                .form-control {
                    padding: 10px 12px;
                }
                
                .submit-btn {
                    padding: 12px 20px;
                    font-size: 1rem;
                }
            }
        </style>
    </head>
    <body>

        
        <%@include file="AdminNavbar.jsp" %>

        <!-- Upload Hero Section -->
        <section class="upload-hero">
            <div class="container">
                <div class="hero-content">
                    <div class="hero-badge">
                        <i class="fas fa-shield-alt mr-2"></i>ADMIN PRIVILEGES
                    </div>
                    <h1 class="hero-title">Add New Study Material</h1>
                    <p class="hero-description">
                        Share valuable educational content with students by uploading notes, study guides, and learning resources to the eNotes platform.
                    </p>
                </div>
            </div>
        </section>

        <!-- Upload Form Section -->
        <main class="upload-section">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-lg-8">
                        <div class="upload-card">
                            <div class="card-header">
                                <i class="fas fa-cloud-upload-alt"></i>
                                <h3>Upload Notes</h3>
                                <p>Fill in the details and select your notes file</p>
                            </div>
                            
                            <div class="card-body">
                                <form id="reg-form" action="AddPosts" method="POST" enctype="multipart/form-data">
                                    <!-- Post Title -->
                                    <div class="form-group">
                                        <label class="form-label">
                                            <i class="fas fa-heading"></i> Post Title
                                        </label>
                                        <input type="text" 
                                               name="ptitle" 
                                               class="form-control" 
                                               placeholder="Enter a descriptive title for your notes"
                                               required>
                                        <small class="form-text text-muted">
                                            Make it clear and descriptive (e.g., "Introduction to Java Programming")
                                        </small>
                                    </div>

                                    <!-- Post Description -->
                                    <div class="form-group">
                                        <label class="form-label">
                                            <i class="fas fa-align-left"></i> Post Description
                                        </label>
                                        <textarea name="description" 
                                                  class="form-control" 
                                                  rows="5"
                                                  placeholder="Describe what this notes contains (topics covered, key concepts, etc.)"
                                                  required></textarea>
                                        <small class="form-text text-muted">
                                            Provide a detailed description to help users understand the content
                                        </small>
                                    </div>

                                    <!-- File Upload -->
                                    <div class="form-group">
                                        <label class="form-label">
                                            <i class="fas fa-file-pdf"></i> Select Notes File
                                        </label>
                                        <input type="file" 
                                               name="pdf" 
                                               class="form-control-file" 
                                               accept=".pdf,.doc,.docx,.ppt,.pptx,.txt"
                                               required>
                                        <div id="fileInfo" class="file-info">
                                            <p><i class="fas fa-info-circle"></i> <span id="fileName">No file selected</span></p>
                                        </div>
                                        <small class="form-text text-muted">
                                            Supported formats: PDF, DOC, DOCX, PPT, PPTX, TXT (Max: 10MB)
                                        </small>
                                    </div>

                                    <!-- Loading Animation -->
                                    <div class="loader" id="loader" style="display:none">
                                        <i class="fas fa-sync-alt fa-spin"></i>
                                        <h4>Uploading your notes...</h4>
                                        <p>Please wait while we process your file</p>
                                    </div>

                                    <!-- Submit Button -->
                                    <button id="submit-btn" type="submit" class="submit-btn">
                                        <i class="fas fa-upload"></i> Upload Notes
                                    </button>
                                </form>
                                
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <!-- Back to Top Button -->
        <a href="#" class="back-to-top" id="backToTop">
            <i class="fas fa-arrow-up"></i>
        </a>
        
        <%@include file="AdminFooter.jsp" %>

        <!-- JavaScript -->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
        
        <style>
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
                font-size: 1.2rem;
                cursor: pointer;
                box-shadow: 0 5px 20px rgba(67, 97, 238, 0.3);
                z-index: 1000;
                opacity: 0;
                visibility: hidden;
                transition: var(--transition);
                text-decoration: none;
            }
            
            .back-to-top.show {
                opacity: 1;
                visibility: visible;
            }
            
            .back-to-top:hover {
                background: var(--gradient-secondary);
                transform: translateY(-5px);
            }
        </style>
        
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
                
                backToTopBtn.on('click', function(e) {
                    e.preventDefault();
                    $('html, body').animate({
                        scrollTop: 0
                    }, 800);
                });
                
                // File input change handler
                $('input[type="file"]').on('change', function() {
                    const fileName = $(this).val().split('\\').pop();
                    const fileInfo = $('#fileInfo');
                    
                    if (fileName) {
                        $('#fileName').text(fileName);
                        fileInfo.addClass('show');
                    } else {
                        fileInfo.removeClass('show');
                    }
                });
                
                // Form submission handler
                $('#reg-form').on('submit', function(e) {
                    const submitBtn = $('#submit-btn');
                    const loader = $('#loader');
                    
                    // Show loader and disable button
                    submitBtn.prop('disabled', true);
                    submitBtn.html('<i class="fas fa-spinner fa-spin"></i> Uploading...');
                    loader.show();
                    
                    // Hide tips during upload
                    $('.quick-tips').slideUp();
                });
                
                // Card hover effect
                $('.upload-card').hover(
                    function() {
                        $(this).css('transform', 'translateY(-5px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Navbar active state
                const currentPage = window.location.pathname.split('/').pop();
                $('.nav-link').each(function() {
                    const linkPage = $(this).attr('href');
                    if (linkPage === currentPage) {
                        $(this).addClass('active');
                    }
                });
                
                // Input focus effects
                $('.form-control').on('focus', function() {
                    $(this).parent().find('.form-label').css('color', 'var(--primary-color)');
                }).on('blur', function() {
                    $(this).parent().find('.form-label').css('color', 'var(--secondary-color)');
                });
                
                // File input styling
                $('.form-control-file').on('click', function() {
                    $(this).css('background', 'rgba(67, 97, 238, 0.1)');
                });
            });
        </script>
    </body>
</html>