package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
@WebServlet("/TestServlet02")
public class TestServlet02 extends HttpServlet {

    @Override
    public void init() throws ServletException {
        System.out.println("init方法被调用");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("Service方法被调用");
    }

    @Override
    public void destroy() {
        System.out.println("destroy方法被调用");
    }
}
