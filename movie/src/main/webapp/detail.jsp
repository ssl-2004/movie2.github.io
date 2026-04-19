<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>电影详情</title>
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
    
    /* 核心：响应式容器 */
    .detail-container { 
        width: 100%; 
        max-width: 1200px; /* 最大宽度限制 */
        margin: 2vw auto; 
        display: flex; 
        flex-wrap: wrap; /* 小屏幕自动换行 */
        gap: 4vw; 
        background: white; 
        padding: 4vw; 
        border-radius: clamp(8px, 1vw, 10px);
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }
    
    .poster {
        flex: 1 1 280px; /* 弹性布局，最小宽度280px */
    }
    
    .poster img { 
        width: 100%; 
        height: auto; /* 高度自适应 */
        max-height: 420px; /* 最大高度限制 */
        object-fit: cover; 
        border-radius: clamp(6px, 0.8vw, 8px);
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }
    
    .info { 
        flex: 2 1 400px; /* 占比更大，最小宽度400px */
        padding-top: 2vw;
    }
    
    .info h1 { 
        color: #333; 
        border-bottom: clamp(2px, 0.3vw, 3px) solid #ff4500; 
        padding-bottom: 1.5vw; 
        margin-bottom: 3vw;
        font-size: clamp(24px, 2.8vw, 32px);
    }
    
    .info p { 
        margin: 2vw 0; 
        font-size: clamp(18px, 1.7vw, 20px); 
        line-height: 1.8;
        color: #444;
    }
    
    .label { 
        font-weight: bold; 
        color: #ff4500; 
        font-size: clamp(20px, 2vw, 22px);
        margin-right: 1vw;
    }
    
    .btn { 
        display: inline-block; 
        padding: clamp(10px, 1.2vw, 12px) clamp(20px, 2.4vw, 24px); 
        text-decoration: none; 
        border-radius: clamp(4px, 0.6vw, 6px); 
        margin-top: 3vw;
        margin-right: 1.5vw;
        font-size: clamp(16px, 1.4vw, 18px); 
        cursor: pointer;
        border: none;
        transition: all 0.3s ease;
    }
    
    .back-btn { 
        background: #666; 
        color: white; 
    }
    
    .back-btn:hover {
        background: #444;
    }
    
    .collect-btn { 
        background: #ff4500; 
        color: white; 
    }
    
    .collect-btn:hover {
        background: #e03e00;
    }
    
    .cancel-collect-btn { 
        background: #ccc; 
        color: #333; 
    }
    
    .cancel-collect-btn:hover {
        background: #bbb;
    }
    
    /* 新增：想看列表按钮样式 */
    .watchlist-btn {
        background: #4CAF50; /* 绿色主题 */
        color: white;
    }
    
    .watchlist-btn:hover {
        background: #45a049;
    }
    
    .login-prompt {
        color: #ff4500;
        margin-top: 3vw;
        font-size: clamp(18px, 1.7vw, 20px);
    }
    
    .login-prompt a {
        color: #ff4500;
        text-decoration: none;
        font-weight: bold;
        font-size: inherit; /* 继承父元素字体大小 */
        
    }
    
    
     /* 分享按钮样式 */
    .share-buttons {
        margin-top: 20px;
    }
    
    .share-btn {
        display: inline-block;
        padding: 8px 15px;
        background: #f0f0f0;
        border-radius: 5px;
        margin-right: 10px;
        text-decoration: none;
        color: #333;
        font-size: 0.9em;
    }
    
    .share-btn:hover {
        background: #e0e0e0;
    }
    /* 提示信息样式 */
    .collect-message {
        margin-top: 2vw;
        font-size: clamp(18px, 1.7vw, 20px);
    }
    
    .success-message {
        color: green;
    }
    
    .error-message {
        color: red;
    }
    
    /* 小屏幕优化 */
    @media (max-width: 768px) {
        .detail-container {
            gap: 2vw;
            padding: 2vw;
        }
        
        .nav {
            padding: 10px 15px;
        }
        
        .nav a {
            margin-right: 15px;
            font-size: 14px;
        }
        
        .nav .user-menu span,
        .nav .user-menu a {
            font-size: 14px;
        }
        
        .nav-search-input {
            width: 150px;
        }
    }
</style>
</head>
<body>
    <!-- 页面主体内容保持不变 -->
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
                String loggedInUser = (String) session.getAttribute("username");
                String loggedInUser2 = (String) session.getAttribute("loggedInUser");
                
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

    <div class="detail-container">
        <%
            String id = request.getParameter("id");
            if (id == null || id.isEmpty()) {
                out.print("<div style='text-align:center; padding:50px;'>无效的电影ID</div>");
                return;
            }
            
            String url = "jdbc:mysql://localhost:3306/movie_db?useUnicode=true&characterEncoding=utf8&serverTimezone=UTC";
            String user = "root";
            String password = "123456";
            
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, user, password);
                
                String sql = "SELECT * FROM movies WHERE id = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, id);
                
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
        %>
                    <div class="poster">
                        <img src="images/<%= rs.getString("poster") %>" 
                             alt="<%= rs.getString("title") %>" 
                             onerror="this.src='https://via.placeholder.com/280x420?text=<%= rs.getString("title") %>'">
                    </div>
                    <div class="info">
                        <h1><%= rs.getString("title") %> (ID: <%= id %>)</h1>
                        <p><span class="label">类型：</span><%= rs.getString("genre") %></p>
                        <p><span class="label">评分：</span><%= rs.getDouble("rating") %>/10</p>
                        <p><span class="label">剧情简介：</span><%= rs.getString("description") == null ? "暂无简介" : rs.getString("description") %></p>
                        
                        <% 
                            String currentUser = (String) session.getAttribute("username");
                            if (currentUser == null) {
                                currentUser = (String) session.getAttribute("loggedInUser");
                            }
                            
                            if (currentUser != null) {
                                PreparedStatement checkStmt = null;
                                ResultSet checkRs = null;
                                boolean isCollected = false;
                                boolean isInWatchlist = false;
                                
                                // 检查收藏状态
                                try {
                                    checkStmt = conn.prepareStatement(
                                        "SELECT * FROM collect WHERE username = ? AND (movie_id = ? OR movie_id = CAST(? AS CHAR))");
                                    checkStmt.setString(1, currentUser);
                                    checkStmt.setString(2, id);
                                    checkStmt.setString(3, id);
                                    checkRs = checkStmt.executeQuery();
                                    isCollected = checkRs.next();
                                } catch (Exception e) {
                                    out.print("检查收藏状态出错：" + e.getMessage());
                                } finally {
                                    if (checkRs != null) try { checkRs.close(); } catch (Exception e) {}
                                    if (checkStmt != null) try { checkStmt.close(); } catch (Exception e) {}
                                }
                                
                                // 检查想看列表状态
                                try {
                                    checkStmt = conn.prepareStatement(
                                        "SELECT * FROM watchlist WHERE username = ? AND (movie_id = ? OR movie_id = CAST(? AS CHAR))");
                                    checkStmt.setString(1, currentUser);
                                    checkStmt.setString(2, id);
                                    checkStmt.setString(3, id);
                                    checkRs = checkStmt.executeQuery();
                                    isInWatchlist = checkRs.next();
                                } catch (Exception e) {
                                    out.print("检查想看列表状态出错：" + e.getMessage());
                                } finally {
                                    if (checkRs != null) try { checkRs.close(); } catch (Exception e) {}
                                    if (checkStmt != null) try { checkStmt.close(); } catch (Exception e) {}
                                }
                        %>
                                <button class="btn <%= isCollected ? "cancel-collect-btn" : "collect-btn" %>"
                                        onclick="handleCollection('<%= id %>', '<%= currentUser.replace("'", "\\'") %>', <%= isCollected %>)">
                                    <%= isCollected ? "取消收藏" : "收藏电影" %>
                                </button>
                                
                                <!-- 新增：想看列表按钮 -->
                                <button class="btn watchlist-btn"
                                        onclick="handleWatchlist('<%= id %>', '<%= currentUser.replace("'", "\\'") %>', <%= isInWatchlist %>)">
                                    <%= isInWatchlist ? "移除想看" : "添加到想看" %>
                                </button>
                        <%
                            } else {
                        %>
                                <div class="login-prompt">请<a href="login.jsp">登录</a>后收藏/标记想看电影</div>
                        <%
                            }
                        %>
                        
                        <a href="javascript:history.back()" class="btn back-btn">返回</a>
                        
                        <!-- 分享功能区域 -->
                        <div class="share-buttons">
                            <span class="label">分享：</span>
                            <a href="javascript:shareToWechat()" class="share-btn">微信</a>
                            <a href="javascript:shareToWeibo()" class="share-btn">微博</a>
                            <a href="javascript:copyLink()" class="share-btn">复制链接</a>
                        </div>
                        
                        <% 
                            String collectMsg = request.getParameter("collectMsg");
                            String msgType = request.getParameter("msgType");
                            if (collectMsg != null) {
                        %>
                                <div class="collect-message <%= msgType != null && msgType.equals("error") ? "error-message" : "success-message" %>">
                                    <%= collectMsg %>
                                </div>
                        <%
                            }
                        %>
                    </div>
        <%
                } else {
                    out.print("<div style='text-align:center; padding:50px;'>未找到该电影</div>");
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
        function handleCollection(movieId, username, isCollected) {
            var url = isCollected ? "removeCollect.jsp" : "addCollection.jsp";
            var xhr = new XMLHttpRequest();
            xhr.open("POST", url, true);
            xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    var res = xhr.responseText;
                    if (res === "success") {
                        window.location.href = "detail.jsp?id=" + movieId + "&collectMsg=" + (isCollected ? "取消收藏成功" : "收藏成功");
                    } else {
                        window.location.href = "detail.jsp?id=" + movieId + "&collectMsg=" + res + "&msgType=error";
                    }
                }
            };
            
            xhr.send("movieId=" + movieId + "&username=" + username);
        }
        
        // 新增：处理想看列表功能
        function handleWatchlist(movieId, username, isInWatchlist) {
            var url = isInWatchlist ? "removeWatchlist.jsp" : "addWatchlist.jsp";
            var xhr = new XMLHttpRequest();
            xhr.open("POST", url, true);
            xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    var res = xhr.responseText;
                    if (res === "success") {
                        window.location.href = "detail.jsp?id=" + movieId + "&collectMsg=" + (isInWatchlist ? "已移除想看列表" : "已添加到想看列表");
                    } else {
                        window.location.href = "detail.jsp?id=" + movieId + "&collectMsg=" + res + "&msgType=error";
                    }
                }
            };
            
            xhr.send("movieId=" + movieId + "&username=" + username);
        }
        
        // 分享功能实现
        function shareToWechat() {
            alert("已生成微信分享链接，请复制链接到微信分享！\n" + window.location.href);
        }
        
        function shareToWeibo() {
            var url = window.location.href;
            var title = document.title;
            window.open("https://service.weibo.com/share/share.php?url=" + encodeURIComponent(url) + "&title=" + encodeURIComponent(title));
        }
        
        function copyLink() {
            var url = window.location.href;
            navigator.clipboard.writeText(url).then(function() {
                alert("链接已复制到剪贴板！");
            }, function(err) {
                // 降级方案：手动创建文本框复制
                var textarea = document.createElement("textarea");
                textarea.value = url;
                document.body.appendChild(textarea);
                textarea.select();
                document.execCommand("copy");
                document.body.removeChild(textarea);
                alert("链接已复制到剪贴板！");
            });
        }
    </script>
</body>
</html>