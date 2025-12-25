package servlet;

import java.io.*;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/SimpleTestServlet")
public class SimpleTestServlet extends HttpServlet {
    private String message;

    public void init() {

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out=response.getWriter();
        String quest1 = request.getParameter("quest1");
        String quest2 = request.getParameter("quest2");
        String[] quest3 = request.getParameterValues("quest3");
        String quest4 = request.getParameter("quest4").trim();
        int score = 0;
        if(quest1!=null && quest1.equals("1")){
            score = score+25;
        }
        if(quest2!=null&& quest2.equals("3")){
            score = score+25;
        }
        if(quest3!=null&&quest3.length==2&&quest3[0].equals("1")&& quest3[1].equals("3")){
            score = score+25;
        }
        if(quest4!=null&& (quest4.equals("HttpServlet")||
                quest4.equals("javax.servlet.http.HttpServlet"))){
            score = score+25;
        }
        out.println("<html><head>");
        out.println("<title>测试结果</title>");
        out.println("</head><body>");
        out.println("你的成绩是："+score+"分");
        out.println("</body></html>");

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        this.doGet(request, response);
    }
}