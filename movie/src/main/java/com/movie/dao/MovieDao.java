package com.movie.dao;

import com.movie.bean.Movie;
import com.movie.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MovieDao {
    
    // 查询所有电影
    public List<Movie> findAllMovies() {
        List<Movie> movies = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM movies ORDER BY id DESC";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Movie movie = new Movie();
                movie.setId(rs.getInt("id"));
                movie.setTitle(rs.getString("title"));
                movie.setGenre(rs.getString("genre"));
                movie.setDescription(rs.getString("description"));
                movie.setPoster(rs.getString("poster"));
                movie.setRating(rs.getDouble("rating"));
                movies.add(movie);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // 使用正确的close方法（三个参数）
            DBUtil.close(conn, pstmt, rs);
        }

        return movies;
    }

    // 按ID查询电影
    public Movie findMovieById(int id) {
        Movie movie = null;
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM movies WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                movie = new Movie();
                movie.setId(rs.getInt("id"));
                movie.setTitle(rs.getString("title"));
                movie.setGenre(rs.getString("genre"));
                movie.setDescription(rs.getString("description"));
                movie.setPoster(rs.getString("poster"));
                movie.setRating(rs.getDouble("rating"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }

        return movie;
    }

    // 按分类查询电影
    public List<Movie> findMoviesByGenre(String genre) {
        List<Movie> movies = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM movies WHERE genre = ? ORDER BY id DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, genre);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Movie movie = new Movie();
                movie.setId(rs.getInt("id"));
                movie.setTitle(rs.getString("title"));
                movie.setGenre(rs.getString("genre"));
                movie.setDescription(rs.getString("description"));
                movie.setPoster(rs.getString("poster"));
                movie.setRating(rs.getDouble("rating"));
                movies.add(movie);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }

        return movies;
    }

    // 电影搜索功能（模糊查询）
    public List<Movie> searchMovies(String keyword) {
        List<Movie> movies = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            // 支持电影名、类型、简介的模糊搜索
            String sql = "SELECT * FROM movies WHERE title LIKE ? OR genre LIKE ? OR description LIKE ? ORDER BY id DESC";
            pstmt = conn.prepareStatement(sql);
            
            // 拼接模糊查询的通配符
            String searchKeyword = "%" + keyword + "%";
            pstmt.setString(1, searchKeyword);
            pstmt.setString(2, searchKeyword);
            pstmt.setString(3, searchKeyword);
            
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Movie movie = new Movie();
                movie.setId(rs.getInt("id"));
                movie.setTitle(rs.getString("title"));
                movie.setGenre(rs.getString("genre"));
                movie.setDescription(rs.getString("description"));
                movie.setPoster(rs.getString("poster"));
                movie.setRating(rs.getDouble("rating"));
                movies.add(movie);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }

        return movies;
    }
}