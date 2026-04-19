package com.movie.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.movie.dao.CollectDao;

@WebServlet("/collect")
public class CollectServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        // 获取参数
        String movieIdStr = request.getParameter("movieId");
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        
        // 日志调试
        System.out.println("收藏请求：username=" + username + ", movieId=" + movieIdStr + ", action=" + action);
        
        // 验证登录状态
        if (username == null) {
            response.getWriter().print("need_login");
            return;
        }
        
        // 验证参数
        if (movieIdStr == null || movieIdStr.isEmpty()) {
            response.getWriter().print("invalid_param");
            return;
        }
        
        try {
            int movieId = Integer.parseInt(movieIdStr);
            CollectDao collectDao = new CollectDao();
            boolean success = false;
            
            // 执行对应操作
            if ("remove".equals(action)) {
                success = collectDao.removeCollect(username, movieId);
            } else {
                success = collectDao.addCollect(username, movieId);
            }
            
            // 返回结果
            response.getWriter().print(success ? "success" : "fail");
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.getWriter().print("invalid_id");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("error");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}