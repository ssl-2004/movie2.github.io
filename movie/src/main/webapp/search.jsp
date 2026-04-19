<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.movie.bean.Movie, com.movie.dao.MovieDao" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>电影搜索结果</title>
    <style>
        * { 
            margin: 0; 
            padding: 0; 
            box-sizing: border-box; 
            font-family: "Microsoft YaHei", sans-serif; 
        }
        
        body { 
            background-color: #f5f5f5; 
        }
        
        .nav {
            background-color: #333;
            height: 60px;
            display: flex;
            align-items: center;
            padding: 0 20px;
        }
        
        .nav a {
            color: #fff;
            text-decoration: none;
            margin-right: 25px;
            font-size: 16px;
        }
        
        .nav .search-box {
            margin-left: 20px;
        }
        
        .nav .search-box form {
            display: flex;
        }
        
        .nav .search-box input {
            padding: 5px;
            border: none;
            border-radius: 3px 0 0 3px;
            outline: none;
            width: 200px;
        }
        
        .nav .search-box button {
            background-color: #ff4500;
            border: none;
            color: white;
            padding: 5px 10px;
            border-radius: 0 3px 3px 0;
            cursor: pointer;
        }
        
        .nav .user-info {
            margin-left: auto;
            color: #fff;
        }
        
        .nav .user-info a {
            color: #ff4500;
            margin-left: 10px;
            text-decoration: underline;
        }
        
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 30px auto;
        }
        
        .search-header {
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
        }
        
        .search-header h2 {
            color: #333;
        }
        
        .search-header .keyword {
            color: #ff4500;
        }
        
        .movie-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 20px;
        }
        
        .movie-card {
            background-color: #fff;
            border-radius: 5px;
            overflow: hidden;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        
        .movie-card:hover {
            transform: translateY(-5px);
        }
        
        .movie-card img {
            width: 100%;
            height: 280px;
            object-fit: cover;
        }
        
        .movie-card h3 {
            padding: 10px;
            font-size: 16px;
            text-align: center;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        
        .empty-tip {
            text-align: center;
            padding: 50px;
            color: #666;
            font-size: 18px;
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <div class="nav">
        <a href="index.jsp">首页</a>
        <a href="genre.jsp?type=喜剧">喜剧</a>
        <a href="genre.jsp?type=悬疑">悬疑</a>
        <a href="genre.jsp?type=动画">动画</a>
        <a href="genre.jsp?type=科幻">科幻</a>
        <a href="myCollect.jsp">我的收藏</a>
        <a href="myWatchlist.jsp">我的想看</a>
        
        <!-- 搜索框 -->
        <div class="search-box">
            <form action="search.jsp" method="get">
                <input type="text" name="keyword" placeholder="搜索电影..." value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
                <button type="submit">搜索</button>
            </form>
        </div>
        
        <!-- 用户信息 -->
        <div class="user-info">
            <% 
                String username = (String) session.getAttribute("username");
                if (username != null) {
            %>
                欢迎，<%= username %> <a href="logoutServlet">退出</a>
            <% 
                } else {
            %>
                <a href="login.jsp">登录</a> | <a href="register.jsp">注册</a>
            <% 
                }
            %>
        </div>
    </div>

    <!-- 主要内容 -->
    <div class="container">
        <% 
            String keyword = request.getParameter("keyword");
            if (keyword == null || keyword.trim().isEmpty()) {
                keyword = "";
            }
        %>
        
        <div class="search-header">
            <h2>搜索结果：<span class="keyword"><%= keyword %></span></h2>
        </div>
        
        <div class="movie-grid">
            <% 
                if (!keyword.isEmpty()) {
                    MovieDao movieDao = new MovieDao();
                    List<Movie> searchResults = movieDao.searchMovies(keyword);
                    
                    if (searchResults.isEmpty()) {
            %>
                        <div class="empty-tip">未找到与 "<%= keyword %>" 相关的电影</div>
            <% 
                    } else {
                        for (Movie movie : searchResults) {
            %>
                            <a href="detail.jsp?id=<%= movie.getId() %>" style="text-decoration: none; color: inherit;">
                                <div class="movie-card">
                                    <img src="images/<%= movie.getPoster() %>" alt="<%= movie.getTitle() %>" onerror="this.src='images/default.jpg'">
                                    <h3><%= movie.getTitle() %></h3>
                                </div>
                            </a>
            <% 
                        }
                    }
                } else {
            %>
                <div class="empty-tip">请输入搜索关键词</div>
            <% 
                }
            %>
        </div>
    </div>
</body>
</html>