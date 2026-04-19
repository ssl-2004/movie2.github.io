<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    response.setContentType("text/plain; charset=UTF-8");
    
    String movieId = request.getParameter("movieId");
    String username = request.getParameter("username");
    
    if (username == null || username.isEmpty() || movieId == null || movieId.isEmpty()) {
        response.getWriter().write("参数错误：用户名或电影ID为空");
        return;
    }
    
    Connection conn = null;
    PreparedStatement pstmt = null;
    
    try {
        String url = "jdbc:mysql://localhost:3306/movie_db?useUnicode=true&characterEncoding=utf8&serverTimezone=UTC";
        String user = "root";
        String password = "123456";
        
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);
        
        String deleteSql = "DELETE FROM collect WHERE username = ? AND (movie_id = ? OR movie_id = CAST(? AS CHAR))";
        pstmt = conn.prepareStatement(deleteSql);
        pstmt.setString(1, username);
        pstmt.setString(2, movieId);
        pstmt.setString(3, movieId);
        
        int rows = pstmt.executeUpdate();
        if (rows > 0) {
            response.getWriter().write("success");
        } else {
            response.getWriter().write("取消收藏失败：未找到对应记录");
        }
        
    } catch (SQLException e) {
        response.getWriter().write("数据库错误：" + e.getMessage());
    } catch (Exception e) {
        response.getWriter().write("系统错误：" + e.getMessage());
    } finally {
        try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>