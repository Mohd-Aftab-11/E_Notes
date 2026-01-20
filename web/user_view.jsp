<%@page import="java.text.SimpleDateFormat" %>
<%@page import="java.util.Date" %>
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
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Study Notes | eNotes</title>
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
                --success-color: #06d6a0;
                --warning-color: #ffd166;
                --danger-color: #ef476f;
                --gradient-primary: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%);
                --gradient-secondary: linear-gradient(135deg, #3a0ca3 0%, #7209b7 100%);
                --shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                --shadow-hover: 0 15px 40px rgba(0, 0, 0, 0.15);
                --shadow-card: 0 5px 15px rgba(0, 0, 0, 0.08);
                --transition: all 0.3s ease;
            }
            
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            
            body {
                font-family: 'Open Sans', sans-serif;
                color: #333;
                line-height: 1.6;
                background: linear-gradient(135deg, #f5f7ff 0%, #eef1ff 100%);
                min-height: 100vh;
            }
            
            h1, h2, h3, h4, h5, h6 {
                font-family: 'Poppins', sans-serif;
                font-weight: 600;
            }
            
            /* Page Header */
            .page-header {
                background: var(--gradient-primary);
                color: white;
                padding: 60px 0 40px;
                margin-top: -1px;
                text-align: center;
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
                background-image: 
                    radial-gradient(circle at 20% 30%, rgba(255, 255, 255, 0.1) 0%, transparent 20%),
                    radial-gradient(circle at 80% 70%, rgba(255, 255, 255, 0.05) 0%, transparent 20%);
            }
            
            .header-content {
                position: relative;
                z-index: 2;
                max-width: 1200px;
                margin: 0 auto;
                padding: 0 20px;
            }
            
            .header-badge {
                display: inline-block;
                background: rgba(76, 201, 240, 0.2);
                color: var(--accent-color);
                padding: 10px 25px;
                border-radius: 50px;
                font-size: 0.9rem;
                font-weight: 600;
                letter-spacing: 1px;
                margin-bottom: 20px;
                border: 1px solid rgba(76, 201, 240, 0.3);
                backdrop-filter: blur(10px);
            }
            
            .page-title {
                font-size: 2.5rem;
                font-weight: 800;
                margin-bottom: 15px;
                line-height: 1.2;
            }
            
            .page-subtitle {
                font-size: 1.1rem;
                opacity: 0.9;
                line-height: 1.7;
                max-width: 700px;
                margin: 0 auto 25px;
            }
            
            /* Stats Cards */
            .stats-container {
                max-width: 1200px;
                margin: -30px auto 40px;
                padding: 0 20px;
                position: relative;
                z-index: 10;
            }
            
            .stat-card {
                background: white;
                border-radius: 15px;
                padding: 25px;
                text-align: center;
                box-shadow: var(--shadow-card);
                margin-bottom: 20px;
                border-top: 4px solid var(--primary-color);
                transition: var(--transition);
            }
            
            .stat-card:hover {
                transform: translateY(-5px);
                box-shadow: var(--shadow-hover);
            }
            
            .stat-icon {
                width: 60px;
                height: 60px;
                background: rgba(67, 97, 238, 0.1);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 15px;
                color: var(--primary-color);
                font-size: 1.5rem;
            }
            
            .stat-number {
                font-size: 2rem;
                font-weight: 700;
                color: var(--secondary-color);
                margin-bottom: 5px;
                line-height: 1;
            }
            
            .stat-label {
                font-size: 0.9rem;
                color: #6c757d;
                font-weight: 500;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
            
            /* Notes Section */
            .notes-section {
                padding: 40px 0;
                position: relative;
            }
            
            .notes-section::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: linear-gradient(135deg, rgba(67, 97, 238, 0.02) 0%, rgba(58, 12, 163, 0.02) 100%);
            }
            
            /* Table Container */
            .table-container {
                background: white;
                border-radius: 15px;
                overflow: hidden;
                box-shadow: var(--shadow-card);
                margin-bottom: 40px;
                position: relative;
                max-width: 1200px;
                margin-left: auto;
                margin-right: auto;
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
                transition: var(--transition);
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
            
            /* Enhanced Table */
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
            
            /* ID Cell */
            .id-cell {
                font-weight: 600;
                color: var(--primary-color);
                font-family: 'Courier New', monospace;
            }
            
            /* Title Cell */
            .title-cell {
                font-weight: 600;
                color: #333;
                word-break: break-word;
                max-width: 200px;
            }
            
            /* Description Cell */
            .description-cell {
                color: #666;
                word-break: break-word;
                max-width: 250px;
            }
            
            .description-short {
                display: block;
                max-height: 60px;
                overflow: hidden;
                text-overflow: ellipsis;
                display: -webkit-box;
                -webkit-line-clamp: 3;
                -webkit-box-orient: vertical;
            }
            
            /* File Cell */
            .file-cell {
                display: flex;
                align-items: center;
                gap: 10px;
            }
            
            .file-icon {
                width: 40px;
                height: 40px;
                background: rgba(67, 97, 238, 0.1);
                border-radius: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                color: var(--primary-color);
                font-size: 1.2rem;
            }
            
            .file-info {
                display: flex;
                flex-direction: column;
            }
            
            .file-name {
                font-weight: 500;
                font-size: 0.9rem;
                color: #333;
            }
            
            .file-type {
                font-size: 0.8rem;
                color: #6c757d;
                text-transform: uppercase;
            }
            
            /* Date Cell */
            .date-cell {
                color: #666;
                font-size: 0.9rem;
            }
            
            /* Download Cell */
            .download-cell {
                min-width: 120px;
            }
            
            .btn-download {
                padding: 8px 16px;
                border-radius: 8px;
                border: none;
                font-weight: 600;
                font-size: 0.85rem;
                cursor: pointer;
                transition: var(--transition);
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
                text-decoration: none !important;
                background: var(--gradient-primary);
                color: white;
                width: 100%;
                text-align: center;
            }
            
            .btn-download:hover {
                background: var(--gradient-secondary);
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
                color: white;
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
            
            /* ========== RESPONSIVE DESIGN ========== */
            
            @media (max-width: 1200px) {
                .table-container {
                    overflow-x: auto;
                }
                
                .table {
                    min-width: 900px;
                }
            }
            
            @media (max-width: 992px) {
                .page-header {
                    padding: 50px 0 30px;
                }
                
                .page-title {
                    font-size: 2rem;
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
                
                .profile-details {
                    padding: 20px;
                }
            }
            
            @media (max-width: 768px) {
                .page-title {
                    font-size: 1.8rem;
                }
                
                .page-subtitle {
                    font-size: 1rem;
                }
                
                .header-badge {
                    font-size: 0.8rem;
                    padding: 8px 20px;
                }
                
                .stat-card {
                    padding: 20px;
                }
                
                .stat-number {
                    font-size: 1.6rem;
                }
                
                .table thead th {
                    padding: 12px 10px;
                    font-size: 0.9rem;
                }
                
                .table td {
                    padding: 10px;
                    font-size: 0.9rem;
                }
                
                .file-icon {
                    width: 35px;
                    height: 35px;
                    font-size: 1rem;
                }
                
                .btn-download {
                    padding: 6px 12px;
                    font-size: 0.8rem;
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
            
            @media (max-width: 576px) {
                body {
                    padding-top: 70px;
                }
                
                .page-header {
                    padding: 40px 0 25px;
                }
                
                .page-title {
                    font-size: 1.6rem;
                }
                
                .page-subtitle {
                    font-size: 0.95rem;
                }
                
                .stat-card {
                    padding: 15px;
                }
                
                .stat-icon {
                    width: 50px;
                    height: 50px;
                    font-size: 1.3rem;
                }
                
                .table-container {
                    margin: 0 10px 30px;
                    border-radius: 12px;
                }
                
                .empty-state {
                    padding: 40px 15px;
                }
                
                .empty-icon {
                    font-size: 2.5rem;
                }
                
                .profile-modal .modal-header {
                    padding: 20px;
                }
                
                .profile-modal .modal-title {
                    font-size: 1.3rem;
                }
                
                .profile-details {
                    padding: 15px;
                }
            }
            
            @media (max-width: 400px) {
                .page-title {
                    font-size: 1.4rem;
                }
                
                .table-title {
                    font-size: 1.1rem;
                }
                
                .btn-download span {
                    display: none;
                }
                
                .btn-download i {
                    margin: 0;
                    font-size: 1.1rem;
                }
            }
        </style>
    </head>
    <body>

        <%@include file="HomeNavBar.jsp" %>
        
        <!-- Page Header -->
        <section class="page-header">
            <div class="header-content">
                <div class="header-badge">
                    <i class="fas fa-book-open mr-2"></i>STUDY MATERIALS
                </div>
                <h1 class="page-title">Available Study Notes</h1>
                <p class="page-subtitle">
                    Browse and download study materials shared by educators and students
                </p>
            </div>
        </section>
        
        <%
            DB.DBConnection db = new DB.DBConnection();
            int totalNotes = 0;
            int pdfNotes = 0;
            int recentNotes = 0;
            
            try {
                // Get total notes count
                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM notes");
                db.rst = db.pstmt.executeQuery();
                if(db.rst.next()) {
                    totalNotes = db.rst.getInt(1);
                }
                
                // Get PDF notes count
                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM notes WHERE pdf LIKE '%.pdf%'");
                db.rst = db.pstmt.executeQuery();
                if(db.rst.next()) {
                    pdfNotes = db.rst.getInt(1);
                }
                
                // Get recent notes (last 7 days)
                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM notes WHERE pdate >= DATE_SUB(NOW(), INTERVAL 7 DAY)");
                db.rst = db.pstmt.executeQuery();
                if(db.rst.next()) {
                    recentNotes = db.rst.getInt(1);
                }
            } catch(Exception e) {
                e.printStackTrace();
            }
        %>
        
        <!-- Stats Cards -->
        <div class="stats-container">
            <div class="row">
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-book"></i>
                        </div>
                        <div class="stat-number"><%= totalNotes %></div>
                        <div class="stat-label">Total Notes</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-file-pdf"></i>
                        </div>
                        <div class="stat-number"><%= pdfNotes %></div>
                        <div class="stat-label">PDF Files</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="stat-number"><%= recentNotes %></div>
                        <div class="stat-label">This Week</div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Notes Section -->
        <section class="notes-section">
            <div class="table-container">
                <div class="table-header">
                    <h3 class="table-title">All Study Materials</h3>
                    <div class="table-controls">
                        <div class="search-box">
                            <input type="text" class="search-input" placeholder="Search notes..." id="searchInput">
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
                                <th scope="col">Title</th>
                                <th scope="col">Description</th>
                                <th scope="col">File</th>
                                <th scope="col">Date</th>
                                <th scope="col">Download</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                try {
                                    db.pstmt = db.con.prepareStatement("select * from notes order by pid");
                                    db.rst = db.pstmt.executeQuery();
                                    int count = 1;
                                    boolean hasNotes = false;
                                    
                                    while (db.rst.next()) {
                                        hasNotes = true;
                                        String pid = db.rst.getString(1);
                                        String title = db.rst.getString(2);
                                        String description = db.rst.getString(3);
                                        String pdf = db.rst.getString(4);
                                        String date = db.rst.getString(5);
                                        String filePath = "../eNotes_Sharing/" + pdf;
                                        
                                        // Get file extension and icon
                                        String fileExt = pdf.substring(pdf.lastIndexOf(".") + 1).toLowerCase();
                                        String fileIcon = "fa-file";
                                        if (fileExt.equals("pdf")) {
                                            fileIcon = "fa-file-pdf";
                                        } else if (fileExt.equals("doc") || fileExt.equals("docx")) {
                                            fileIcon = "fa-file-word";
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
                                <td class="id-cell">#<%= pid %></td>
                                <td class="title-cell" title="<%= title %>">
                                    <%= title.length() > 30 ? title.substring(0, 30) + "..." : title %>
                                </td>
                                <td class="description-cell" title="<%= description %>">
                                    <span class="description-short">
                                        <%= description.length() > 60 ? description.substring(0, 60) + "..." : description %>
                                    </span>
                                </td>
                                <td>
                                    <div class="file-cell">
                                        <div class="file-icon">
                                            <i class="fas <%= fileIcon %>"></i>
                                        </div>
                                        <div class="file-info">
                                            <span class="file-name" title="<%= pdf %>">
                                                <%= pdf.length() > 20 ? pdf.substring(0, 20) + "..." : pdf %>
                                            </span>
                                            <span class="file-type"><%= fileExt.toUpperCase() %></span>
                                        </div>
                                    </div>
                                </td>
                                <td class="date-cell">
                                    <i class="far fa-calendar mr-1"></i> <%= formattedDate %>
                                </td>
                                <td class="download-cell">
                                    <a href="<%= filePath %>" download class="btn-download">
                                        <i class="fas fa-download"></i> <span>Download</span>
                                    </a>
                                </td>
                            </tr>
                            
                            <%
                                        count++;
                                    }
                                    
                                    if (!hasNotes) {
                            %>
                            
                            <tr>
                                <td colspan="7">
                                    <div class="empty-state">
                                        <div class="empty-icon">
                                            <i class="fas fa-book"></i>
                                        </div>
                                        <h4>No Notes Available</h4>
                                        <p>No study materials have been uploaded yet.</p>
                                    </div>
                                </td>
                            </tr>
                            
                            <%
                                    }
                                } catch (Exception e) {
                                    e.printStackTrace();
                            %>
                            
                            <tr>
                                <td colspan="7">
                                    <div class="empty-state">
                                        <div class="empty-icon">
                                            <i class="fas fa-exclamation-circle"></i>
                                        </div>
                                        <h4>Error Loading Notes</h4>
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
        </section>

        <%@include file="Footer_Bar.jsp" %>
        
        <!-- Profile Modal -->
        <div class="modal fade profile-modal" id="profile-Modal" tabindex="-1" role="dialog" aria-labelledby="profileModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="profileModalLabel">
                            <i class="fas fa-user-circle"></i> My Profile
                        </h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="profile-details">
                            <%
                                try {
                                    String email = session.getAttribute("User").toString();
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
                        <a href="Logout" class="btn btn-danger">
                            <i class="fas fa-sign-out-alt mr-1"></i>Logout
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- JavaScript -->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"></script>
        
        <script>
            $(document).ready(function() {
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
                
                // Download button effects
                $('.btn-download').hover(
                    function() {
                        $(this).css('transform', 'translateY(-2px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Stats card hover effects
                $('.stat-card').hover(
                    function() {
                        $(this).css('transform', 'translateY(-5px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
                
                // Tooltips for truncated content
                $('.title-cell, .description-cell, .file-name').each(function() {
                    const originalText = $(this).attr('title');
                    if (originalText) {
                        $(this).attr('data-toggle', 'tooltip');
                        $(this).attr('title', originalText);
                    }
                });
                
                // Initialize tooltips
                $('[data-toggle="tooltip"]').tooltip();
                
                // Logout confirmation
                $('.btn-danger[href*="Logout"]').on('click', function(e) {
                    if(!confirm('Are you sure you want to logout?')) {
                        e.preventDefault();
                    }
                });
            });
            
            // Add fade-in animation for table rows
            document.addEventListener('DOMContentLoaded', function() {
                const rows = document.querySelectorAll('tbody tr');
                rows.forEach((row, index) => {
                    row.style.opacity = '0';
                    row.style.transform = 'translateY(20px)';
                    setTimeout(() => {
                        row.style.transition = 'all 0.5s ease';
                        row.style.opacity = '1';
                        row.style.transform = 'translateY(0)';
                    }, index * 50);
                });
            });
        </script>
    </body>
</html>