package Reg;

import DB.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@MultipartConfig
public class Singup extends HttpServlet {

   protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter())
        {
            String check=request.getParameter("check");
             if(check==null)
            {
                out.println("please check term and condition");
            }
            else
            {
             String name=request.getParameter("user_name");
            String email=request.getParameter("email");
            String password=request.getParameter("pswd");
            String gender=request.getParameter("gender");
            String about=request.getParameter("about");
            
            DB.DBConnection db=new DB.DBConnection();
            db.pstmt=db.con.prepareStatement("INSERT INTO USER(name,email,pass,gender,about) values(?,?,?,?,?)");
            db.pstmt.setString(1, name);
            db.pstmt.setString(2, email);
            db.pstmt.setString(3, password);
            db.pstmt.setString(4, gender);
            db.pstmt.setString(5, about);
            
            int i=db.pstmt.executeUpdate();
            if(i>0)
            {
             out.println("done");
            }
            else
            {
             out.println("error");   
            }
            
            }
        }
        catch(Exception e)
        {
            e.printStackTrace();
        }
    }
}
