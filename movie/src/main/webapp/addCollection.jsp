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
        
        String checkSql = "SELECT * FROM collect WHERE username = ? AND movie_id = ?";
        pstmt = conn.prepareStatement(checkSql);
        pstmt.setString(1, username);
        pstmt.setString(2, movieId);
        
        ResultSet rs = pstmt.executeQuery();
        if (rs.next()) {
            response.getWriter().write("already_collected");
            return;
        }
        
        pstmt.close();
        
        String insertSql = "INSERT INTO collect (username, movie_id) VALUES (?, ?)";
        pstmt = conn.prepareStatement(insertSql);
        pstmt.setString(1, username);
        pstmt.setString(2, movieId);
        
        int rows = pstmt.executeUpdate();
        if (rows > 0) {
            response.getWriter().write("success");
        } else {
            response.getWriter().write("收藏失败：未插入任何记录");
        }
        
    } catch (SQLException e) {
        if (e.getErrorCode() == 1062) {
            response.getWriter().write("already_collected");
        } else {
            response.getWriter().write("数据库错误：" + e.getMessage() + " (错误码：" + e.getErrorCode() + ")");
        }
    } catch (Exception e) {
        response.getWriter().write("系统错误：" + e.getMessage());
    } finally {
        try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>