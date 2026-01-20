package Admin;

import com.oreilly.servlet.multipart.Part;
import com.oreilly.servlet.multipart.FilePart;
import com.oreilly.servlet.multipart.MultipartParser;
import com.oreilly.servlet.multipart.ParamPart;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AddPosts extends HttpServlet {

    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            try {
                String fileName = null;
                String fileSavePath = getServletContext().getRealPath("/");
                File f = null;
                int i = 0;
                long s = 0;
                String[] value = new String[6];
                
                try {
                    MultipartParser mps = new MultipartParser(request, 50 * 1024 * 1024);
                    Part part;
                    while ((part = (Part) mps.readNextPart()) != null) {
                        String name = part.getName();
                        if (part.isParam()) {
                            ParamPart parampart = (ParamPart) part;
                            value[i] = parampart.getStringValue();
                            i++;
                        } else if (part.isFile()) {
                            FilePart filePart = (FilePart) part;
                            fileName = filePart.getFileName();

                            if (fileName != null) {
                                long fileSize = filePart.writeTo(new java.io.File("D:\\E Notes\\web\\files"));
                            }
                        }
                    }

                    DB.DBConnection db = new DB.DBConnection();
                    db.pstmt = db.con.prepareStatement("INSERT INTO notes(ptitle,Description,img) VALUES(?,?,?)");
                    db.pstmt.setString(1, value[0]);
                    db.pstmt.setString(2, value[1]);
                    db.pstmt.setString(3, ("./" + fileName));
                    int i1 = db.pstmt.executeUpdate();
                    
                    if (i1 > 0) {
                        // Display modern success page instead of alert
                        out.println(getSuccessPage(value[0], fileName));
                    } else {
                        out.println(getErrorPage());
                    }
                    
                } catch (Exception e) {
                    e.printStackTrace();
                    out.println(getErrorPage());
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println(getErrorPage());
            }
        }
    }
    
    private String getSuccessPage(String title, String fileName) {
        return "<!DOCTYPE html>\n" +
               "<html>\n" +
               "<head>\n" +
               "    <meta charset=\"UTF-8\">\n" +
               "    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n" +
               "    <title>Upload Successful - eNotes</title>\n" +
               "    <!-- Bootstrap 4 -->\n" +
               "    <link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css\">\n" +
               "    <!-- Font Awesome 6 -->\n" +
               "    <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css\">\n" +
               "    <!-- Google Fonts -->\n" +
               "    <link href=\"https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Open+Sans:wght@300;400;600&display=swap\" rel=\"stylesheet\">\n" +
               "    \n" +
               "    <style>\n" +
               "        :root {\n" +
               "            --primary-color: #4361ee;\n" +
               "            --secondary-color: #3a0ca3;\n" +
               "            --accent-color: #4cc9f0;\n" +
               "            --light-color: #f8f9fa;\n" +
               "            --dark-color: #212529;\n" +
               "            --gradient-primary: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%);\n" +
               "            --gradient-secondary: linear-gradient(135deg, #3a0ca3 0%, #7209b7 100%);\n" +
               "            --gradient-light: linear-gradient(135deg, #f8f9ff 0%, #f0f4ff 100%);\n" +
               "            --shadow: 0 10px 30px rgba(0, 0, 0, 0.1);\n" +
               "            --transition: all 0.3s ease;\n" +
               "        }\n" +
               "        \n" +
               "        * {\n" +
               "            margin: 0;\n" +
               "            padding: 0;\n" +
               "            box-sizing: border-box;\n" +
               "        }\n" +
               "        \n" +
               "        body {\n" +
               "            font-family: 'Open Sans', sans-serif;\n" +
               "            color: var(--dark-color);\n" +
               "            line-height: 1.6;\n" +
               "            background: var(--gradient-light);\n" +
               "            min-height: 100vh;\n" +
               "            display: flex;\n" +
               "            flex-direction: column;\n" +
               "            justify-content: center;\n" +
               "            align-items: center;\n" +
               "            padding: 20px;\n" +
               "        }\n" +
               "        \n" +
               "        h1, h2, h3, h4, h5, h6 {\n" +
               "            font-family: 'Poppins', sans-serif;\n" +
               "            font-weight: 600;\n" +
               "        }\n" +
               "        \n" +
               "        .success-container {\n" +
               "            max-width: 800px;\n" +
               "            width: 100%;\n" +
               "        }\n" +
               "        \n" +
               "        .success-card {\n" +
               "            background: white;\n" +
               "            border-radius: 20px;\n" +
               "            overflow: hidden;\n" +
               "            box-shadow: var(--shadow);\n" +
               "            transition: var(--transition);\n" +
               "            border: 1px solid rgba(67, 97, 238, 0.1);\n" +
               "            margin-bottom: 30px;\n" +
               "        }\n" +
               "        \n" +
               "        .success-header {\n" +
               "            background: var(--gradient-primary);\n" +
               "            color: white;\n" +
               "            padding: 40px 30px;\n" +
               "            text-align: center;\n" +
               "            position: relative;\n" +
               "            overflow: hidden;\n" +
               "        }\n" +
               "        \n" +
               "        .success-header::before {\n" +
               "            content: '';\n" +
               "            position: absolute;\n" +
               "            top: 0;\n" +
               "            left: 0;\n" +
               "            width: 100%;\n" +
               "            height: 100%;\n" +
               "            background-image: \n" +
               "                radial-gradient(circle at 20% 80%, rgba(255, 255, 255, 0.1) 0%, transparent 20%),\n" +
               "                radial-gradient(circle at 80% 20%, rgba(255, 255, 255, 0.05) 0%, transparent 20%);\n" +
               "        }\n" +
               "        \n" +
               "        .success-icon {\n" +
               "            font-size: 4rem;\n" +
               "            margin-bottom: 20px;\n" +
               "            color: #4ade80;\n" +
               "            position: relative;\n" +
               "            z-index: 2;\n" +
               "            animation: bounce 1s ease infinite alternate;\n" +
               "        }\n" +
               "        \n" +
               "        @keyframes bounce {\n" +
               "            0% { transform: translateY(0); }\n" +
               "            100% { transform: translateY(-10px); }\n" +
               "        }\n" +
               "        \n" +
               "        .success-header h1 {\n" +
               "            font-size: 2.5rem;\n" +
               "            font-weight: 800;\n" +
               "            margin-bottom: 10px;\n" +
               "            position: relative;\n" +
               "            z-index: 2;\n" +
               "        }\n" +
               "        \n" +
               "        .success-header p {\n" +
               "            font-size: 1.1rem;\n" +
               "            opacity: 0.9;\n" +
               "            position: relative;\n" +
               "            z-index: 2;\n" +
               "        }\n" +
               "        \n" +
               "        .success-content {\n" +
               "            padding: 40px;\n" +
               "        }\n" +
               "        \n" +
               "        .details-card {\n" +
               "            background: rgba(67, 97, 238, 0.05);\n" +
               "            border-radius: 15px;\n" +
               "            padding: 25px;\n" +
               "            margin-bottom: 30px;\n" +
               "            border-left: 4px solid var(--accent-color);\n" +
               "        }\n" +
               "        \n" +
               "        .detail-item {\n" +
               "            display: flex;\n" +
               "            justify-content: space-between;\n" +
               "            align-items: center;\n" +
               "            padding: 12px 0;\n" +
               "            border-bottom: 1px solid rgba(0, 0, 0, 0.05);\n" +
               "        }\n" +
               "        \n" +
               "        .detail-item:last-child {\n" +
               "            border-bottom: none;\n" +
               "        }\n" +
               "        \n" +
               "        .detail-label {\n" +
               "            font-weight: 600;\n" +
               "            color: var(--secondary-color);\n" +
               "            display: flex;\n" +
               "            align-items: center;\n" +
               "            gap: 10px;\n" +
               "        }\n" +
               "        \n" +
               "        .detail-label i {\n" +
               "            color: var(--primary-color);\n" +
               "        }\n" +
               "        \n" +
               "        .detail-value {\n" +
               "            color: var(--dark-color);\n" +
               "            font-weight: 500;\n" +
               "        }\n" +
               "        \n" +
               "        .action-buttons {\n" +
               "            display: flex;\n" +
               "            gap: 15px;\n" +
               "            margin-top: 30px;\n" +
               "            flex-wrap: wrap;\n" +
               "        }\n" +
               "        \n" +
               "        .btn-action {\n" +
               "            flex: 1;\n" +
               "            min-width: 200px;\n" +
               "            padding: 15px 30px;\n" +
               "            border-radius: 10px;\n" +
               "            font-weight: 600;\n" +
               "            font-size: 1rem;\n" +
               "            transition: var(--transition);\n" +
               "            text-decoration: none;\n" +
               "            text-align: center;\n" +
               "            display: flex;\n" +
               "            align-items: center;\n" +
               "            justify-content: center;\n" +
               "            gap: 10px;\n" +
               "        }\n" +
               "        \n" +
               "        .btn-primary {\n" +
               "            background: var(--gradient-primary);\n" +
               "            color: white;\n" +
               "            border: none;\n" +
               "        }\n" +
               "        \n" +
               "        .btn-primary:hover {\n" +
               "            background: var(--gradient-secondary);\n" +
               "            color: white;\n" +
               "            transform: translateY(-3px);\n" +
               "            box-shadow: 0 10px 20px rgba(67, 97, 238, 0.3);\n" +
               "        }\n" +
               "        \n" +
               "        .btn-secondary {\n" +
               "            background: rgba(67, 97, 238, 0.1);\n" +
               "            color: var(--primary-color);\n" +
               "            border: 2px solid var(--primary-color);\n" +
               "        }\n" +
               "        \n" +
               "        .btn-secondary:hover {\n" +
               "            background: var(--primary-color);\n" +
               "            color: white;\n" +
               "            transform: translateY(-3px);\n" +
               "        }\n" +
               "        \n" +
               "        .next-steps {\n" +
               "            margin-top: 40px;\n" +
               "            padding: 25px;\n" +
               "            background: rgba(76, 201, 240, 0.1);\n" +
               "            border-radius: 15px;\n" +
               "            border: 2px solid rgba(76, 201, 240, 0.2);\n" +
               "        }\n" +
               "        \n" +
               "        .next-steps h4 {\n" +
               "            color: var(--secondary-color);\n" +
               "            margin-bottom: 15px;\n" +
               "            display: flex;\n" +
               "            align-items: center;\n" +
               "            gap: 10px;\n" +
               "        }\n" +
               "        \n" +
               "        .next-steps ul {\n" +
               "            list-style: none;\n" +
               "            padding: 0;\n" +
               "        }\n" +
               "        \n" +
               "        .next-steps li {\n" +
               "            padding: 8px 0;\n" +
               "            color: #666;\n" +
               "            display: flex;\n" +
               "            align-items: flex-start;\n" +
               "            gap: 10px;\n" +
               "        }\n" +
               "        \n" +
               "        .next-steps li i {\n" +
               "            color: var(--primary-color);\n" +
               "            margin-top: 3px;\n" +
               "        }\n" +
               "        \n" +
               "        @media (max-width: 768px) {\n" +
               "            body {\n" +
               "                padding: 15px;\n" +
               "            }\n" +
               "            \n" +
               "            .success-header {\n" +
               "                padding: 30px 20px;\n" +
               "            }\n" +
               "            \n" +
               "            .success-header h1 {\n" +
               "                font-size: 2rem;\n" +
               "            }\n" +
               "            \n" +
               "            .success-icon {\n" +
               "                font-size: 3rem;\n" +
               "            }\n" +
               "            \n" +
               "            .success-content {\n" +
               "                padding: 25px;\n" +
               "            }\n" +
               "            \n" +
               "            .detail-item {\n" +
               "                flex-direction: column;\n" +
               "                align-items: flex-start;\n" +
               "                gap: 5px;\n" +
               "            }\n" +
               "            \n" +
               "            .action-buttons {\n" +
               "                flex-direction: column;\n" +
               "            }\n" +
               "            \n" +
               "            .btn-action {\n" +
               "                min-width: 100%;\n" +
               "            }\n" +
               "        }\n" +
               "        \n" +
               "        @media (max-width: 480px) {\n" +
               "            .success-header h1 {\n" +
               "                font-size: 1.6rem;\n" +
               "            }\n" +
               "            \n" +
               "            .success-header p {\n" +
               "                font-size: 1rem;\n" +
               "            }\n" +
               "        }\n" +
               "    </style>\n" +
               "</head>\n" +
               "<body>\n" +
               "    <div class=\"success-container\">\n" +
               "        <div class=\"success-card\">\n" +
               "            <div class=\"success-header\">\n" +
               "                <i class=\"fas fa-check-circle success-icon\"></i>\n" +
               "                <h1>Notes Uploaded Successfully!</h1>\n" +
               "                <p>Your study material has been added to the eNotes platform and is now available for students.</p>\n" +
               "            </div>\n" +
               "            \n" +
               "            <div class=\"success-content\">\n" +
               "                <div class=\"details-card\">\n" +
               "                    <div class=\"detail-item\">\n" +
               "                        <span class=\"detail-label\">\n" +
               "                            <i class=\"fas fa-heading\"></i> Notes Title\n" +
               "                        </span>\n" +
               "                        <span class=\"detail-value\">" + title + "</span>\n" +
               "                    </div>\n" +
               "                    \n" +
               "                    <div class=\"detail-item\">\n" +
               "                        <span class=\"detail-label\">\n" +
               "                            <i class=\"fas fa-file-pdf\"></i> File Name\n" +
               "                        </span>\n" +
               "                        <span class=\"detail-value\">" + fileName + "</span>\n" +
               "                    </div>\n" +
               "                    \n" +
               "                    <div class=\"detail-item\">\n" +
               "                        <span class=\"detail-label\">\n" +
               "                            <i class=\"fas fa-calendar-check\"></i> Upload Time\n" +
               "                        </span>\n" +
               "                        <span class=\"detail-value\">" + new java.util.Date() + "</span>\n" +
               "                    </div>\n" +
               "                    \n" +
               "                    <div class=\"detail-item\">\n" +
               "                        <span class=\"detail-label\">\n" +
               "                            <i class=\"fas fa-shield-alt\"></i> Status\n" +
               "                        </span>\n" +
               "                        <span class=\"detail-value\" style=\"color: #4ade80; font-weight: 600;\">\n" +
               "                            <i class=\"fas fa-check-circle mr-1\"></i> Published\n" +
               "                        </span>\n" +
               "                    </div>\n" +
               "                </div>\n" +
               "                \n" +
               "                <div class=\"action-buttons\">\n" +
               "                    <a href=\"Add_notes.jsp\" class=\"btn-action btn-secondary\">\n" +
               "                        <i class=\"fas fa-plus-circle\"></i> Add More Notes\n" +
               "                    </a>\n" +
               "                    <a href=\"Admin_Home.jsp\" class=\"btn-action btn-primary\">\n" +
               "                        <i class=\"fas fa-tachometer-alt\"></i> Back to Dashboard\n" +
               "                    </a>\n" +
               "                    <a href=\"View_Notes.jsp\" class=\"btn-action btn-primary\">\n" +
               "                        <i class=\"fas fa-book\"></i> View All Notes\n" +
               "                    </a>\n" +
               "                </div>\n" +
               "            </div>\n" +
               "        </div>\n" +
               "    </div>\n" +
               "    \n" +
               "    <script>\n" +
               "        // Button hover effects\n" +
               "        document.querySelectorAll('.btn-action').forEach(button => {\n" +
               "            button.addEventListener('mouseenter', function() {\n" +
               "                this.style.transform = 'translateY(-3px)';\n" +
               "            });\n" +
               "            button.addEventListener('mouseleave', function() {\n" +
               "                this.style.transform = 'translateY(0)';\n" +
               "            });\n" +
               "        });\n" +
               "        \n" +
               "        // Auto-redirect after 10 seconds\n" +
               "        setTimeout(function() {\n" +
               "            window.location.href = 'View_Notes.jsp';\n" +
               "        }, 10000);\n" +
               "    </script>\n" +
               "</body>\n" +
               "</html>";
    }
    
    private String getErrorPage() {
        return "<!DOCTYPE html>\n" +
               "<html>\n" +
               "<head>\n" +
               "    <meta charset=\"UTF-8\">\n" +
               "    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n" +
               "    <title>Upload Failed - eNotes</title>\n" +
               "    <!-- Bootstrap 4 -->\n" +
               "    <link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css\">\n" +
               "    <!-- Font Awesome 6 -->\n" +
               "    <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css\">\n" +
               "    \n" +
               "    <style>\n" +
               "        body {\n" +
               "            background: linear-gradient(135deg, #f8f9ff 0%, #f0f4ff 100%);\n" +
               "            min-height: 100vh;\n" +
               "            display: flex;\n" +
               "            justify-content: center;\n" +
               "            align-items: center;\n" +
               "            padding: 20px;\n" +
               "        }\n" +
               "        \n" +
               "        .error-card {\n" +
               "            max-width: 600px;\n" +
               "            width: 100%;\n" +
               "            background: white;\n" +
               "            border-radius: 15px;\n" +
               "            padding: 40px;\n" +
               "            text-align: center;\n" +
               "            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);\n" +
               "        }\n" +
               "        \n" +
               "        .error-icon {\n" +
               "            font-size: 4rem;\n" +
               "            color: #ff6b6b;\n" +
               "            margin-bottom: 20px;\n" +
               "        }\n" +
               "        \n" +
               "        h1 {\n" +
               "            color: #dc3545;\n" +
               "            margin-bottom: 15px;\n" +
               "        }\n" +
               "        \n" +
               "        p {\n" +
               "            color: #666;\n" +
               "            margin-bottom: 25px;\n" +
               "        }\n" +
               "        \n" +
               "        .btn {\n" +
               "            margin: 5px;\n" +
               "        }\n" +
               "    </style>\n" +
               "</head>\n" +
               "<body>\n" +
               "    <div class=\"error-card\">\n" +
               "        <i class=\"fas fa-exclamation-circle error-icon\"></i>\n" +
               "        <h1>Upload Failed</h1>\n" +
               "        <p>There was an error uploading your notes. Please try again.</p>\n" +
               "        <div>\n" +
               "            <a href=\"Add_notes.jsp\" class=\"btn btn-primary\">\n" +
               "                <i class=\"fas fa-redo mr-1\"></i> Try Again\n" +
               "            </a>\n" +
               "            <a href=\"Admin_Home.jsp\" class=\"btn btn-secondary\">\n" +
               "                <i class=\"fas fa-home mr-1\"></i> Back to Dashboard\n" +
               "            </a>\n" +
               "        </div>\n" +
               "    </div>\n" +
               "</body>\n" +
               "</html>";
    }
}