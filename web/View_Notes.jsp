<%@page import="java.text.SimpleDateFormat" %>
<%@page import="java.util.Date" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage Notes | eNotes Admin</title>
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
                max-width: 200px;
                word-break: break-word;
            }
            
            /* Description Cell */
            .description-cell {
                color: #666;
                max-width: 300px;
                word-break: break-word;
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
            
            /* Action Cell */
            .action-cell {
                min-width: 180px;
            }
            
            .action-buttons {
                display: flex;
                gap: 8px;
                flex-wrap: wrap;
            }
            
            .action-btn {
                padding: 6px 12px;
                border-radius: 6px;
                border: none;
                font-weight: 600;
                font-size: 0.85rem;
                cursor: pointer;
                transition: all 0.2s ease;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 5px;
                text-decoration: none !important;
                min-width: 80px;
            }
            
            .btn-view {
                background: rgba(76, 201, 240, 0.1);
                color: var(--accent-color);
                border: 1px solid rgba(76, 201, 240, 0.3);
            }
            
            .btn-view:hover {
                background: var(--accent-color);
                color: white;
                transform: translateY(-2px);
                box-shadow: 0 3px 8px rgba(76, 201, 240, 0.3);
            }
            
            .btn-download {
                background: rgba(6, 214, 160, 0.1);
                color: var(--success-color);
                border: 1px solid rgba(6, 214, 160, 0.3);
            }
            
            .btn-download:hover {
                background: var(--success-color);
                color: white;
                transform: translateY(-2px);
                box-shadow: 0 3px 8px rgba(6, 214, 160, 0.3);
            }
            
            .btn-delete {
                background: rgba(239, 71, 111, 0.1);
                color: var(--danger-color);
                border: 1px solid rgba(239, 71, 111, 0.3);
            }
            
            .btn-delete:hover {
                background: var(--danger-color);
                color: white;
                transform: translateY(-2px);
                box-shadow: 0 3px 8px rgba(239, 71, 111, 0.3);
            }
            
            /* Status Badges */
            .status-badge {
                display: inline-block;
                padding: 4px 12px;
                border-radius: 15px;
                font-size: 0.8rem;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
            
            .badge-published {
                background: rgba(6, 214, 160, 0.1);
                color: var(--success-color);
                border: 1px solid rgba(6, 214, 160, 0.3);
            }
            
            .badge-pending {
                background: rgba(255, 209, 102, 0.1);
                color: var(--warning-color);
                border: 1px solid rgba(255, 209, 102, 0.3);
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
                
                .file-icon {
                    width: 35px;
                    height: 35px;
                    font-size: 1rem;
                }
                
                .action-btn {
                    padding: 5px 8px;
                    font-size: 0.8rem;
                    min-width: 70px;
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
                    flex-direction: column;
                    gap: 5px;
                }
                
                .action-btn {
                    width: 100%;
                    justify-content: center;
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
                        <i class="fas fa-book-open mr-2"></i>NOTES MANAGEMENT
                    </div>
                    <h1 class="page-title">All Study Notes</h1>
                    <p class="page-subtitle">View and manage all uploaded study materials and notes</p>
                </div>
            </div>
        </div>
        
        <%
            DB.DBConnection db = new DB.DBConnection();
            int totalNotes = 0;
            int pdfNotes = 0;
            int docNotes = 0;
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
                
                // Get DOC notes count
                db.pstmt = db.con.prepareStatement("SELECT COUNT(*) FROM notes WHERE pdf LIKE '%.doc%' OR pdf LIKE '%.docx%'");
                db.rst = db.pstmt.executeQuery();
                if(db.rst.next()) {
                    docNotes = db.rst.getInt(1);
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
        
        <!-- Stats Section -->
        <div class="container">
            <div class="row stats-container">
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-book"></i>
                        </div>
                        <div class="stat-number"><%= totalNotes %></div>
                        <div class="stat-label">Total Notes</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-file-pdf"></i>
                        </div>
                        <div class="stat-number"><%= pdfNotes %></div>
                        <div class="stat-label">PDF Files</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-file-word"></i>
                        </div>
                        <div class="stat-number"><%= docNotes %></div>
                        <div class="stat-label">DOC Files</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="stat-number"><%= recentNotes %></div>
                        <div class="stat-label">This Week</div>
                    </div>
                </div>
            </div>
            
            <!-- Notes Table -->
            <div class="table-container">
                <div class="table-header">
                    <h3 class="table-title">Uploaded Notes Database</h3>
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
                                <th scope="col">Status</th>
                                <th scope="col">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                try {
                                    db.pstmt = db.con.prepareStatement("SELECT * FROM notes ORDER BY pid DESC");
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
                                        
                                        // Determine status (simulated)
                                        String status = "published";
                                        String statusClass = "badge-published";
                                        if (count % 5 == 0) {
                                            status = "pending";
                                            statusClass = "badge-pending";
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
                                <td>
                                    <span class="status-badge <%= statusClass %>">
                                        <%= status.toUpperCase() %>
                                    </span>
                                </td>
                                <td class="action-cell">
                                    <div class="action-buttons">
                                        <a href="<%= filePath %>" target="_blank" class="action-btn btn-view">
                                            <i class="fas fa-eye"></i> View
                                        </a>
                                        <a href="<%= filePath %>" download class="action-btn btn-download">
                                            <i class="fas fa-download"></i> Download
                                        </a>
                                        <button class="action-btn btn-delete" onclick="deleteNote(<%= count %>, '<%= title %>')">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </div>
                                </td>
                            </tr>
                            
                            <%
                                        count++;
                                    }
                                    
                                    if (!hasNotes) {
                            %>
                            
                            <tr>
                                <td colspan="8">
                                    <div class="empty-state">
                                        <div class="empty-icon">
                                            <i class="fas fa-book"></i>
                                        </div>
                                        <h4>No Notes Found</h4>
                                        <p>No study notes have been uploaded yet.</p>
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
                        $(this).css('transform', 'translateY(-2px)');
                    },
                    function() {
                        $(this).css('transform', 'translateY(0)');
                    }
                );
            });
            
            // Delete note function
            function deleteNote(count, title) {
                if (confirm(`Are you sure you want to delete note #${count}:\n"${title}"?`)) {
                    // In real application, this would make an API call
                    alert(`Note "${title}" has been deleted.`);
                }
            }
            
            // Add animation for table rows
            document.addEventListener('DOMContentLoaded', function() {
                const rows = document.querySelectorAll('tbody tr');
                rows.forEach((row, index) => {
                    row.style.opacity = '0';
                    row.style.transform = 'translateY(20px)';
                    setTimeout(() => {
                        row.style.transition = 'all 0.5s ease';
                        row.style.opacity = '1';
                        row.style.transform = 'translateY(0)';
                    }, index * 100);
                });
            });
        </script>
    </body>
</html>