<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>光影简集观影小站首页</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: "Microsoft YaHei", sans-serif; }
body { background-color: #f5f5f5; }

/* 导航栏样式 */
.nav { 
    background: #333; 
    padding: 15px 20px; 
    margin-bottom: 30px;
    display: flex;
    align-items: center;
    justify-content: space-between; /* 使搜索栏右对齐 */
}
.nav a { 
    color: white; 
    margin-right: 25px; 
    text-decoration: none; 
    font-size: 16px;
}

/* 搜索栏样式 */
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
}
.nav .user-menu a {
    margin-right: 10px;
}

/* 轮播图样式 */
.carousel { 
    width: 90%; 
    max-width: 1200px;
    height: 400px; 
    overflow: hidden; 
    position: relative;
    margin: 0 auto 40px;
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}
.carousel-item {
    position: absolute;
    width: 100%;
    height: 100%;
    opacity: 0;
    transition: opacity 0.5s ease;
    cursor: pointer; /* 添加指针样式 */
}
.carousel-item.active {
    opacity: 1;
    z-index: 1; /* 确保当前轮播图在最上层 */
}
.carousel-item a {
    display: block;
    width: 100%;
    height: 100%;
    text-decoration: none;
}
.carousel-item img { 
    width: 100%; 
    height: 100%; 
    object-fit: cover; 
}
.carousel-caption {
    position: absolute;
    bottom: 20px;
    left: 20px;
    background: rgba(0,0,0,0.7);
    color: white;
    padding: 15px;
    border-radius: 5px;
    z-index: 2; /* 确保标题在图片上方 */
}

/* 容器样式 */
.container { 
    width: 90%; 
    max-width: 1200px; 
    margin: 0 auto 40px;
}
.section-title { 
    font-size: 28px; 
    margin-bottom: 30px; 
    padding-left: 15px; 
    border-left: 5px solid #ff4500; 
}

.search-result {
    color: #666;
    margin: -20px 0 20px 15px;
    font-size: 16px;
}

/* 电影网格样式 */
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
            <form action="index.jsp" method="get" style="display: flex;">
                <input type="text" name="keyword" class="nav-search-input" 
                       placeholder="搜索电影..." 
                       value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
                <button type="submit" class="nav-search-btn">搜索</button>
            </form>
        </div>
        
        <%-- 登录状态显示区域 --%>
        <div class="user-menu">
            <%
                // 从Session获取登录用户名
                String loggedInUser = (String) session.getAttribute("username");
                String loggedInUser2 = (String) session.getAttribute("loggedInUser");
                
                // 优先使用已登录的用户名
                String username = null;
                if (loggedInUser != null && !loggedInUser.isEmpty()) {
                    username = loggedInUser;
                } else if (loggedInUser2 != null && !loggedInUser2.isEmpty()) {
                    username = loggedInUser2;
                }
                
                if (username != null) {
            %>
                    <span>欢迎，<%= username %></span>
                    <a href="logout.jsp">退出登录</a>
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

    <%
        String keyword = request.getParameter("keyword");
        boolean isSearch = keyword != null && !keyword.trim().isEmpty();
    %>

    <!-- 轮播图 - 只有非搜索状态才显示 -->
    <% if (!isSearch) { %>
    <div class="carousel" onclick="handleCarouselClick()">
        <div class="carousel-item active" data-id="1">
            <img src="images/1.jpg" alt="飞驰人生2" onerror="this.src='https://via.placeholder.com/1200x400?text=飞驰人生2'">
            <div class="carousel-caption">
                <h2>飞驰人生2</h2>
            </div>
        </div>
        <div class="carousel-item" data-id="9">
            <img src="images/9.jpg" alt="浪浪山小妖怪" onerror="this.src='https://via.placeholder.com/1200x400?text=浪浪山小妖怪'">
            <div class="carousel-caption">
                <h2>浪浪山小妖怪</h2>
            </div>
        </div>
        <div class="carousel-item" data-id="30">
            <img src="images/30.jpg" alt="星际穿越" onerror="this.src='https://via.placeholder.com/1200x400?text=五个失踪的少年'">
            <div class="carousel-caption">
                <h2>星际穿越</h2>
            </div>
        </div>
    </div>
    <% } %>

    <!-- 热门电影区域 -->
    <div class="container">
        <% if (isSearch) { %>
            <h2 class="section-title">搜索结果</h2>
            <p class="search-result">正在显示包含 "<%= keyword %>" 的电影</p>
        <% } else { %>
            <h2 class="section-title">热门电影</h2>
        <% } %>

        <div class="movie-grid">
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
                    
                    String sql;
                    if (isSearch) {
                        // 搜索功能：模糊匹配电影名称
                        sql = "SELECT id, title, poster FROM movies WHERE title LIKE ? ORDER BY id";
                        pstmt = conn.prepareStatement(sql);
                        pstmt.setString(1, "%" + keyword.trim() + "%");
                    } else {
                        // 默认显示热门电影（前8部）
                        sql = "SELECT id, title, poster FROM movies ORDER BY id LIMIT 8";
                        pstmt = conn.prepareStatement(sql);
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
                        if (isSearch) {
                            out.print("<div class='empty-tip'>没有找到包含 \"" + keyword + "\" 的电影</div>");
                        } else {
                            out.print("<div class='empty-tip'>暂无电影数据</div>");
                        }
                    }
                    
                } catch (Exception e) {
                    out.print("加载电影失败：" + e.getMessage());
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
                    try { if (conn != null) conn.close(); } catch (Exception e) {}
                }
            %>
        </div>
    </div>

    <script>
        // 轮播图自动切换
        let slideIndex = 0;
        let slides = document.getElementsByClassName("carousel-item");
        showSlides();
        
        function showSlides() {
            for (let i = 0; i < slides.length; i++) {
                slides[i].classList.remove("active");
                slides[i].style.zIndex = "0";
            }
            slideIndex++;
            if (slideIndex > slides.length) {slideIndex = 1}
            slides[slideIndex-1].classList.add("active");
            slides[slideIndex-1].style.zIndex = "1";
            setTimeout(showSlides, 3000);
        }
        
        // 处理轮播图点击事件
        function handleCarouselClick() {
            // 找到当前激活的轮播图
            let activeSlide = document.querySelector('.carousel-item.active');
            if (activeSlide) {
                let movieId = activeSlide.getAttribute('data-id');
                // 跳转到对应的详情页
                window.location.href = 'detail.jsp?id=' + movieId;
            }
        }
    </script>
</body>
</html>