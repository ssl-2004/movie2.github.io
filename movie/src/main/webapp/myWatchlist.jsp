<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>我的想看列表</title>
<style>
    * { 
        margin: 0; 
        padding: 0; 
        box-sizing: border-box; 
        font-family: "Microsoft YaHei", sans-serif; 
    }
    
    body { 
        background-color: #f5f5f5; 
        padding: 0 2vw;
    }
    
    .nav { 
        background: #333; 
        padding: 15px 20px; 
        margin-bottom: 30px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }
    
    .nav a { 
        color: white; 
        margin-right: 25px; 
        text-decoration: none; 
        font-size: 16px;
    }
    
    .nav-search {
        display: flex;
        align-items: center;
    }
    
    .nav-search-input {
        padding: 8px 12px;
        border: none;
        border-radius: 4px 0 0 4px;
        font-size: 14px;
        outline: none;
        width: 200px;
    }
    
    .nav-search-btn {
        padding: 8px 15px;
        background: #ff4500;
        color: white;
        border: none;
        border-radius: 0 4px 4px 0;
        font-size: 14px;
        cursor: pointer;
        transition: background-color 0.3s;
    }
    
    .nav-search-btn:hover {
        background: #e03e00;
    }
    
    .nav .user-menu {
        display: flex;
        align-items: center;
    }
    
    .nav .user-menu span {
        color: white;
        margin-right: 15px;
        font-size: 16px;
    }
    
    .nav .user-menu a {
        margin-right: 10px;
        font-size: 16px;
    }
    
    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 2vw;
        background: white;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }
    
    .page-title {
        font-size: 24px;
        margin-bottom: 20px;
        padding-bottom: 10px;
        border-bottom: 2px solid #ff4500;
        font-weight: bold;
        color: #333;
    }
    
    .movie-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
        gap: 2vw;
    }
    
    .movie-card {
        text-align: center;
        border: 1px solid #eee;
        border-radius: 8px;
        padding: 1vw;
        transition: transform 0.3s;
    }
    
    .movie-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }
    
    .movie-card img {
        width: 100%;
        height: 280px;
        object-fit: cover;
        border-radius: 8px;
        margin-bottom: 1vw;
    }
    
    .movie-title {
        font-size: 16px;
        color: #333;
        text-decoration: none;
        display: block;
    }
    
    .empty-message {
        grid-column: 1/-1;
        text-align: center;
        padding: 5vw;
        font-size: 18px;
        color: #666;
    }
    
    .remove-btn {
        display: inline-block;
        padding: 0.5vw 1vw;
        background: #f44336;
        color: white;
        text-decoration: none;
        border-radius: 5px;
        font-size: 14px;
        border: none;
        cursor: pointer;
        margin-top: 0.5vw;
    }
</style>
</head>
<body>
    <div class="nav">
        <div>
            <a href="index.jsp">首页</a>
            <a href="genre.jsp?type=喜剧">喜剧</a>
            <a href="genre.jsp?type=动画">动画</a>
            <a href="genre.jsp?type=悬疑">悬疑</a>
            <a href="genre.jsp?type=科幻">科幻</a>
            <a href="myCollect.jsp">我的收藏</a>
            <a href="myWatchlist.jsp">我的想看</a>
        </div>
        
        <!-- 搜索栏 -->
        <div class="nav-search">
            <form action="index.jsp" method="get" style="display: flex; width: 100%;">
                <input type="text" name="keyword" class="nav-search-input" 
                       placeholder="搜索电影..." 
                       value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
                <button type="submit" class="nav-search-btn">搜索</button>
            </form>
        </div>
        
        <%-- 登录状态显示区域 --%>
        <div class="user-menu">
            <%
                String username = (String) session.getAttribute("username");
                if (username == null) {
                    username = (String) session.getAttribute("loggedInUser");
                }
                
                if (username != null) {
            %>
                    <span>欢迎，<%= username %></span>
                    <a href="logout.jsp">退出登录</a>
            <%
                } else {
                    response.sendRedirect("login.jsp");
                    return;
                }
            %>
        </div>
    </div>

    <div class="container">
        <h2 class="page-title">我的想看列表</h2>
        
        <%
            String url = "jdbc:mysql://localhost:3306/movie_db?useUnicode=true&characterEncoding=utf8&serverTimezone=UTC";
            String user = "root";
            String password = "123456";
            
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, user, password);
                
                String sql = "SELECT m.*, w.add_time FROM movies m JOIN watchlist w ON m.id = w.movie_id WHERE w.username = ? ORDER BY w.add_time DESC";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, username);
                
                rs = pstmt.executeQuery();
                
                if (!rs.isBeforeFirst()) {
        %>
                    <div class="empty-message">你的想看列表还是空的，快去添加想看的电影吧！</div>
        <%
                } else {
        %>
                    <div class="movie-grid">
                        <% while (rs.next()) { %>
                            <div class="movie-card">
                                <a href="detail.jsp?id=<%= rs.getString("id") %>">
                                    <img src="images/<%= rs.getString("poster") %>" 
                                         alt="<%= rs.getString("title") %>"
                                         onerror="this.src='https://via.placeholder.com/200x280?text=<%= rs.getString("title") %>'">
                                    <span class="movie-title"><%= rs.getString("title") %></span>
                                </a>
                                <div class="movie-genre"><%= rs.getString("genre") %> | 评分: <%= rs.getDouble("rating") %>/10</div>
                                <button class="remove-btn" onclick="removeFromWatchlist('<%= rs.getString("id") %>')">移除</button>
                            </div>
                        <% } %>
                    </div>
        <%
                }
                
            } catch (Exception e) {
                out.print("错误：" + e.getMessage());
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception e) {}
                if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
                if (conn != null) try { conn.close(); } catch (Exception e) {}
            }
        %>
    </div>
    
    <script>
        function removeFromWatchlist(movieId) {
            if (confirm("确定要从想看列表中移除这部电影吗？")) {
                var xhr = new XMLHttpRequest();
                xhr.open("POST", "removeWatchlist.jsp", true);
                xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
                
                xhr.onload = function() {
                    if (xhr.status === 200) {
                        if (xhr.responseText === "success") {
                            window.location.reload();
                        } else {
                            alert(xhr.responseText);
                        }
                    }
                };
                
                xhr.send("movieId=" + movieId + "&username=<%= username %>");
            }
        }
    </script>
</body>
</html>