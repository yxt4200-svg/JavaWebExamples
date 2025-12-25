package servlet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
@WebServlet("/loginCheck")
public class loginCheck extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String a,b;
        a=request.getParameter("username");
        b=request.getParameter("userPwd");
        if("sa".equals(a)&&"123".equals(b)){
            request.getSession().setAttribute("u",a);
            response.sendRedirect("loginOK.jsp");
            //RequestDispatcher rd=request.getRequestDispatcher("loginOK.jsp");
            //rd.forward(request,response);
        }
    }
}
