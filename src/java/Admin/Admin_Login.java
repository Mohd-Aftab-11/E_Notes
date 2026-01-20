package Admin;

import DB.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import msg.Message;

public class Admin_Login extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String userEmail = request.getParameter("email");
            String userPassword = request.getParameter("pswd");
            
            HttpSession session=request.getSession();
            session.setAttribute("Admin",userEmail);

            DB.DBConnection db = new DB.DBConnection();
            db.pstmt = db.con.prepareStatement("SELECT * FROM USER WHERE email=? AND pass=? AND utype='Admin'");
            db.pstmt.setString(1, userEmail);
            db.pstmt.setString(2, userPassword);
            db.rst = db.pstmt.executeQuery();

            if (db.rst.next())
            {
                response.sendRedirect("Admin_Home.jsp");
             }
            else{
              Message msg=new Message("Invalid Detailes ! try with another","error","alert-danger");
             HttpSession s=request.getSession();
             s.setAttribute("msg",msg);
             response.sendRedirect("Admin_Login_Page.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
