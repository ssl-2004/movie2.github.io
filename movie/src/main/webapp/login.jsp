<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户登录</title>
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

.login-container {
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

.login-btn {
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

.login-btn:hover {
    background-color: #e03e00;
}

.error-message {
    color: #dc3545;
    text-align: center;
    margin-bottom: 15px;
    padding: 10px;
    background-color: #f8d7da;
    border-radius: 4px;
}

.back-link {
    text-align: center;
    margin-top: 15px;
}

.back-link a {
    color: #ff4500;
    text-decoration: none;
}
</style>
</head>
<body>
    <div class="login-container">
        <h2>用户登录</h2>
        
        <%-- 显示错误提示 --%>
        <% 
            String error = request.getParameter("error");
            if ("fail".equals(error)) {
        %>
                <div class="error-message">用户名或密码错误！</div>
        <% 
            } else if ("empty".equals(error)) {
        %>
                <div class="error-message">用户名和密码不能为空！</div>
        <% 
            }
        %>
        
        <%-- 登录表单：必须用POST方式，action指向loginServlet --%>
        <form action="loginServlet" method="post">
            <div class="form-group">
                <label for="username">用户名：</label>
                <input type="text" id="username" name="username" placeholder="请输入用户名" required>
            </div>
            <div class="form-group">
                <label for="password">密码：</label>
                <input type="password" id="password" name="password" placeholder="请输入密码" required>
            </div>
            <button type="submit" class="login-btn">登录</button>
        </form>
        
        <div class="back-link">
            <a href="index.jsp">返回首页</a>
        </div>
    </div>
    
</body>
</html>