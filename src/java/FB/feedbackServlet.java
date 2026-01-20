
package FB;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class feedbackServlet extends HttpServlet {

    
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) 
        {
          String name=request.getParameter("name");
          String email=request.getParameter("email");
          String subject=request.getParameter("subject");
          String message=request.getParameter("message");
          DB.DBConnection db=new DB.DBConnection();
          db.pstmt=db.con.prepareStatement("insert into feedback (name,email,subject,message) values(?,?,?,?)");
          db.pstmt.setString(1, name);
          db.pstmt.setString(2, email);
          db.pstmt.setString(3, subject);
          db.pstmt.setString(4, message);
          
          int i=db.pstmt.executeUpdate();
          if(i>0)
          {
            response.sendRedirect("index.jsp");out.println("<script>alert('Message send sucessfully')</script>");
          
          }
          
        }
        catch(Exception e)
        {
            e.printStackTrace();
        }
    }
}
