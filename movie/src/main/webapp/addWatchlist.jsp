<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    response.setContentType("text/plain; charset=UTF-8");
    
    String movieId = request.getParameter("movieId");
    String username = request.getParameter("username");
    
    if (movieId == null || movieId.isEmpty() || username == null || username.isEmpty()) {
        response.getWriter().write("参数错误");
        return;
    }
    
    String url = "jdbc:mysql://localhost:3306/movie_db?useUnicode=true&characterEncoding=utf8&serverTimezone=UTC";
    String user = "root";
    String password = "123456";
    
    Connection conn = null;
    PreparedStatement pstmt = null;
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);
        
        String sql = "INSERT INTO watchlist (username, movie_id) VALUES (?, ?)";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, username);
        pstmt.setString(2, movieId);
        
        pstmt.executeUpdate();
        response.getWriter().write("success");
        
    } catch (SQLException e) {
        if (e.getErrorCode() == 1062) {
            response.getWriter().write("该电影已在你的想看列表中");
        } else {
            response.getWriter().write("数据库错误：" + e.getMessage());
        }
    } catch (Exception e) {
        response.getWriter().write("错误：" + e.getMessage());
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
%>