<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户注册</title>
<style>
body {
    font-family: "Microsoft YaHei", sans-serif;
    background-color: #f5f5f5;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.register-container {
    background-color: #fff;
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    width: 350px;
}

h2 {
    text-align: center;
    color: #333;
    margin-bottom: 20px;
}

.form-group {
    margin-bottom: 15px;
}

label {
    display: block;
    margin-bottom: 5px;
    color: #666;
}

input {
    width: 100%;
    padding: 10px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 16px;
}

input:focus {
    outline: none;
    border-color: #ff4500;
}

.register-btn {
    width: 100%;
    padding: 12px;
    background-color: #ff4500;
    color: #fff;
    border: none;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    margin-top: 10px;
}

.register-btn:hover {
    background-color: #e03e00;
}

.message {
    text-align: center;
    margin-bottom: 15px;
    padding: 10px;
    border-radius: 4px;
}

.success {
    background-color: #d4edda;
    color: #155724;
}

.error {
    background-color: #f8d7da;
    color: #721c24;
}

.login-link {
    text-align: center;
    margin-top: 15px;
}

.login-link a {
    color: #ff4500;
    text-decoration: none;
}
</style>
</head>
<body>
    <div class="register-container">
        <h2>用户注册</h2>
        
        <%
            // 处理注册提交
            String message = null;
            String msgType = null;
            
            if ("POST".equals(request.getMethod())) {
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String repassword = request.getParameter("repassword");
                
                // 表单验证
                if (username == null || username.trim().isEmpty()) {
                    message = "用户名不能为空！";
                    msgType = "error";
                } else if (password == null || password.trim().isEmpty()) {
                    message = "密码不能为空！";
                    msgType = "error";
                } else if (!password.equals(repassword)) {
                    message = "两次输入的密码不一致！";
                    msgType = "error";
                } else {
                    // 数据库连接配置
                    String url = "jdbc:mysql://localhost:3306/movie_db?useUnicode=true&characterEncoding=utf8&serverTimezone=UTC";
                    String dbUser = "root";
                    String dbPassword = "123456"; // 替换为你的数据库密码
                    
                    Connection conn = null;
                    PreparedStatement pstmt = null;
                    
                    try {
                        // 加载驱动并连接数据库
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        conn = DriverManager.getConnection(url, dbUser, dbPassword);
                        
                        // 检查用户名是否已存在
                        pstmt = conn.prepareStatement("SELECT * FROM users WHERE username = ?");
                        pstmt.setString(1, username);
                        ResultSet rs = pstmt.executeQuery();
                        
                        if (rs.next()) {
                            message = "用户名已存在！";
                            msgType = "error";
                        } else {
                            // 插入新用户
                            pstmt.close();
                            pstmt = conn.prepareStatement("INSERT INTO users (username, password) VALUES (?, ?)");
                            pstmt.setString(1, username);
                            pstmt.setString(2, password);
                            
                            int rows = pstmt.executeUpdate();
                            if (rows > 0) {
                                message = "注册成功！请登录";
                                msgType = "success";
                            } else {
                                message = "注册失败，请重试！";
                                msgType = "error";
                            }
                        }
                        
                        rs.close();
                    } catch (ClassNotFoundException e) {
                        message = "数据库驱动加载失败：" + e.getMessage();
                        msgType = "error";
                    } catch (SQLException e) {
                        message = "数据库操作错误：" + e.getMessage();
                        msgType = "error";
                    } catch (Exception e) {
                        message = "系统错误：" + e.getMessage();
                        msgType = "error";
                    } finally {
                        // 关闭资源
                        try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
                        try { if (conn != null) conn.close(); } catch (Exception e) {}
                    }
                }
            }
        %>
        
        <%-- 显示提示信息 --%>
        <% if (message != null) { %>
            <div class="message <%= msgType %>">
                <%= message %>
            </div>
        <% } %>
        
        <%-- 注册表单 --%>
        <form method="post">
            <div class="form-group">
                <label for="username">用户名：</label>
                <input type="text" id="username" name="username" placeholder="请输入用户名" required value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>">
            </div>
            <div class="form-group">
                <label for="password">密码：</label>
                <input type="password" id="password" name="password" placeholder="请输入密码" required>
            </div>
            <div class="form-group">
                <label for="repassword">确认密码：</label>
                <input type="password" id="repassword" name="repassword" placeholder="请再次输入密码" required>
            </div>
            <button type="submit" class="register-btn">注册</button>
        </form>
        
        <div class="login-link">
            已有账号？<a href="login.jsp">立即登录</a>
        </div>
    </div>
</body>
</html>