<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>电影分类</title>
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
        background: #333; 
        padding: 15px 20px; 
        display: flex;
        align-items: center;
        position: sticky;
        top: 0;
        z-index: 100;
    }
    
    .nav a { 
        color: white; 
        margin-right: 25px; 
        text-decoration: none; 
        font-size: 16px;
    }
    
    /* 导航栏搜索框样式 */
    .nav-search {
        margin-left: 20px;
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
    
    .nav a:hover {
        color: #ff4500;
    }
    
    .nav .user-menu {
        margin-left: auto;
        display: flex;
        align-items: center;
    }
    
    .nav .user-menu span {
        color: white;
        margin-right: 15px;
    }
    
    .container {
        width: 90%;
        max-width: 1200px;
        margin: 30px auto;
    }
    
    .genre-title { 
    font-size: 28px; 
    margin-bottom: 30px; 
    padding-left: 15px; 
    border-left: 5px solid #ff4500; 
}
    
    .movie-grid { 
        display: grid; 
        grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); 
        gap: 30px; 
    }
    
    .movie-card { 
        background: white;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        transition: transform 0.3s ease;
    }
    
    .movie-card:hover {
        transform: translateY(-8px);
    }
    
    .movie-card img { 
        width: 100%; 
        height: 330px; 
        object-fit: cover; 
    }
    
    .movie-card h3 {
        padding: 15px;
        font-size: 16px;
        text-align: center;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
        background-color: #f9f9f9;
    }
    
    .movie-card a {
        text-decoration: none;
        color: #333;
        display: block;
    }
    
    .empty-tip {
        grid-column: 1/-1;
        text-align: center;
        padding: 80px;
        background: white;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        font-size: 18px;
        color: #666;
    }
</style>
</head>
<body>
    <!-- 导航栏 -->
    <div class="nav">
        <a href="index.jsp">首页</a>
        <a href="genre.jsp?type=喜剧">喜剧</a>
        <a href="genre.jsp?type=动画">动画</a>
        <a href="genre.jsp?type=悬疑">悬疑</a>
        <a href="genre.jsp?type=科幻">科幻</a>
        <a href="myCollect.jsp">我的收藏</a>
        <a href="myWatchlist.jsp">我的想看</a>
        
        <!-- 导航栏搜索框 -->
        <div class="nav-search">
            <form action="index.jsp" method="get" style="display: flex;">
                <input type="text" name="keyword" class="nav-search-input" 
                       placeholder="搜索电影..." 
                       value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
                <button type="submit" class="nav-search-btn">搜索</button>
            </form>
        </div>
        
        <div class="user-menu">
            <% 
                String username = (String) session.getAttribute("username");
                String loggedInUser2 = (String) session.getAttribute("loggedInUser");
                
                String displayName = null;
                if (username != null && !username.isEmpty()) {
                    displayName = username;
                } else if (loggedInUser2 != null && !loggedInUser2.isEmpty()) {
                    displayName = loggedInUser2;
                }
                
                if (displayName != null) {
            %>
                <span>欢迎, <%= displayName %></span>
                <a href="logout.jsp">退出</a>
            <% 
                } else {
            %>
                <a href="login.jsp">登录</a>
                <a href="register.jsp">注册</a>
            <% 
                }
            %>
        </div>
    </div>

    <div class="container">
        <%
            String genre = request.getParameter("type");
            if (genre == null) genre = "全部";
        %>
        <h2 class="section-title"><%= genre %>电影</h2>

        <div class="movie-grid">
            <%
                String url = "jdbc:mysql://localhost:3306/movie_db?useUnicode=true&characterEncoding=utf8&serverTimezone=UTC";
                String user = "root";
                String password = "123456"; // 改成你的数据库密码
                
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection(url, user, password);
                    
                    String sql;
                    if ("全部".equals(genre)) {
                        sql = "SELECT id, title, poster FROM movies";
                        pstmt = conn.prepareStatement(sql);
                    } else {
                        sql = "SELECT id, title, poster FROM movies WHERE genre = ?";
                        pstmt = conn.prepareStatement(sql);
                        pstmt.setString(1, genre);
                    }
                    
                    rs = pstmt.executeQuery();
                    
                    boolean hasData = false;
                    while (rs.next()) {
                        hasData = true;
            %>
                        <div class="movie-card">
                            <a href="detail.jsp?id=<%= rs.getInt("id") %>">
                                <img src="images/<%= rs.getString("poster") %>" 
                                     alt="<%= rs.getString("title") %>" 
                                     onerror="this.src='https://via.placeholder.com/220x330?text=<%= rs.getString("title") %>'">
                                <h3><%= rs.getString("title") %></h3>
                            </a>
                        </div>
            <%
                    }
                    
                    if (!hasData) {
                        out.print("<div class='empty-tip'>暂无该分类电影</div>");
                    }
                    
                } catch (Exception e) {
                    out.print("错误: " + e.getMessage());
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception e) {}
                    if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
                    if (conn != null) try { conn.close(); } catch (Exception e) {}
                }
            %>
        </div>
    </div>
</body>
</html>