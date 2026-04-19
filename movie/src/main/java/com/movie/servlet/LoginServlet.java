package com.movie.servlet;

import com.movie.bean.User;
import com.movie.dao.UserDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/loginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 直接访问登录Servlet时跳转到登录页面
        response.sendRedirect("login.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 设置编码防止中文乱码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        // 获取表单提交的参数
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // 参数非空验证
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            response.sendRedirect("login.jsp?error=empty");
            return;
        }
        
        // 调用UserDao进行数据库验证
        UserDao userDao = new UserDao();
        User user = userDao.login(username, password);
        
        if (user != null) {
            // 登录成功：创建Session并存储用户信息
            HttpSession session = request.getSession(true);
            session.setAttribute("username", user.getUsername());
            session.setMaxInactiveInterval(3600); // Session有效期1小时
            
            // 跳转到首页
            response.sendRedirect("index.jsp");
        } else {
            // 登录失败：返回登录页并提示错误
            response.sendRedirect("login.jsp?error=fail");
        }
    }
}