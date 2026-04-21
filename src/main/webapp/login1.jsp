<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>登录</title>
  <link rel="stylesheet" href="css/common.css">
  <style>
    .error { color: red; margin: 10px 0; }

    /* 新的左右布局样式 */
    .login-wrapper {
      display: flex;
      align-items: center;
      justify-content: center;
      min-height: 100vh;
      background-color: #f5f7fa;
    }

    .login-container {
      display: flex;
      width: 900px;
      background: white;
      border-radius: 16px;
      box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
      overflow: hidden;
    }

    .login-image {
      width: 50%;
      background-color: #1f4e79;
    }

    .login-image img {
      width: 100%;
      height: 100%;
      object-fit: cover; /* 保持图片比例并填满容器 */
      display: block;
    }

    .login-form-box {
      width: 50%;
      padding: 60px 40px;
      text-align: center;
    }

    .login-form-box h2 {
      color: #1f4e79;
      margin-bottom: 30px;
    }

    .login-form-box form {
      display: flex;
      flex-direction: column;
      gap: 15px;
    }

    .login-form-box input {
      padding: 12px 15px;
      border: 1px solid #ddd;
      border-radius: 6px;
      font-size: 15px;
    }

    .login-form-box input:focus {
      border-color: #2c5a91;
      outline: none;
    }

    .login-form-box button {
      padding: 12px;
      background: #1f4e79;
      color: white;
      border: none;
      border-radius: 6px;
      font-size: 16px;
      cursor: pointer;
      transition: background 0.2s;
    }

    .login-form-box button:hover {
      background: #163b5e;
    }

    .login-form-box a {
      color: #2c5a91;
      text-decoration: none;
      margin-top: 15px;
      display: inline-block;
    }

    .login-form-box a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
<div class="login-wrapper">
  <div class="login-container">
    <!-- 左边：图片区域 -->
    <div class="login-image">
      <!-- 你可以替换成自己的图片，比如放在 upload 目录里 -->
      <img src="photo/one.jpg" alt="贸易系统">
    </div>

    <!-- 右边：表单区域 -->
    <div class="login-form-box">
      <h2>贸易管理系统-登录</h2>

      <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null && !msg.trim().equals("")) {
      %>
      <div class="error"><%= msg %></div>
      <% } %>

      <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
        <input name="username" placeholder="用户名" required>
        <input name="password" type="password" placeholder="密码" required>
        <button type="submit">登录</button>
      </form>

      <br>
      <a href="register.jsp">去注册</a>
    </div>
  </div>
</div>
</body>
</html>