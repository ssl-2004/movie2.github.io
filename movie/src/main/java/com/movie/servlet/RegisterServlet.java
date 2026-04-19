package com.movie.servlet;

import com.movie.bean.User;
import com.movie.dao.UserDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/registerServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        // 获取表单参数
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String repassword = request.getParameter("repassword");
        
        // 验证参数
        if (username == null || username.isEmpty() || 
            password == null || password.isEmpty() ||
            repassword == null || repassword.isEmpty()) {
            response.sendRedirect("register.jsp?msg=用户名和密码不能为空&type=error");
            return;
        }
        
        // 验证两次密码是否一致
        if (!password.equals(repassword)) {
            response.sendRedirect("register.jsp?msg=两次输入的密码不一致&type=error");
            return;
        }
        
        // 创建用户对象
        User user = new User(username, password);
        UserDao userDao = new UserDao();
        
        // 执行注册
        boolean success = userDao.register(user);
        
        if (success) {
            response.sendRedirect("login.jsp?msg=注册成功，请登录&type=success");
        } else {
            response.sendRedirect("register.jsp?msg=用户名已存在&type=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }
}