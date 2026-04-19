package com.movie.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import com.movie.bean.Movie;

public class CollectDao {
    // 数据库配置（请根据你的实际环境修改）
    private static final String URL = "jdbc:mysql://localhost:3306/movie_db?useUnicode=true&characterEncoding=utf8&serverTimezone=UTC&allowPublicKeyRetrieval=true&useSSL=false";
    private static final String USER = "root";
    private static final String PWD = "123456";

    // 添加收藏（修复版本）
    public boolean addCollect(String username, int movieId) {
        if (username == null || username.isEmpty() || movieId <= 0) {
            System.out.println("收藏失败：参数无效（username=" + username + ", movieId=" + movieId + ")");
            return false;
        }
        
        Connection conn = null;
        try {
            // 加载驱动
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // 建立连接
            conn = DriverManager.getConnection(URL, USER, PWD);
            System.out.println("数据库连接成功");
            
            // 插入收藏记录（使用INSERT IGNORE避免重复）
            String sql = "INSERT IGNORE INTO collect (username, movie_id) VALUES (?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setInt(2, movieId);
            
            int result = pstmt.executeUpdate();
            System.out.println("收藏操作影响行数：" + result);
            
            return result > 0;
            
        } catch (ClassNotFoundException e) {
            System.out.println("JDBC驱动加载失败：" + e.getMessage());
            e.printStackTrace();
            return false;
        } catch (Exception e) {
            System.out.println("数据库操作失败：" + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            try { 
                if (conn != null) conn.close(); 
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    // 取消收藏
    public boolean removeCollect(String username, int movieId) {
        if (username == null || username.isEmpty() || movieId <= 0) {
            return false;
        }
        
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PWD);
            
            String sql = "DELETE FROM collect WHERE username = ? AND movie_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setInt(2, movieId);
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }

    // 检查是否已收藏
    public boolean isCollected(String username, int movieId) {
        if (username == null || username.isEmpty() || movieId <= 0) {
            return false;
        }
        
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PWD);
            
            String sql = "SELECT 1 FROM collect WHERE username = ? AND movie_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setInt(2, movieId);
            
            ResultSet rs = pstmt.executeQuery();
            return rs.next();
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }

    // 查询用户收藏
    public List<Movie> getUserCollects(String username) {
        List<Movie> list = new ArrayList<>();
        
        if (username == null || username.isEmpty()) {
            return list;
        }
        
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PWD);
            
            String sql = "SELECT c.movie_id, m.title, m.poster FROM collect c " +
                        "LEFT JOIN movies m ON c.movie_id = m.id " +
                        "WHERE c.username = ?";
            
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Movie movie = new Movie();
                movie.setId(rs.getInt("movie_id"));
                movie.setTitle(rs.getString("title") != null ? rs.getString("title") : "未知电影");
                movie.setPoster(rs.getString("poster") != null ? rs.getString("poster") : "default.jpg");
                
                list.add(movie);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
        
        return list;
    }
}