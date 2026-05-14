<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>登录</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { background:#f5f7fa; font-family:"Microsoft YaHei",sans-serif; }
    .box {
      display: flex;
      align-items: center;
      justify-content: center;
      min-height: 100vh;
    }
    .card {
      width: 800px;
      height: 520px;
      background: white;
      border-radius: 16px;
      box-shadow: 0 8px 30px rgba(0,0,0,0.08);
      display: flex;
      overflow: hidden;
    }
    .left {
      width: 50%;
      background: #1f4e79;
    }
    .left img {
      width:100%; height:100%; object-fit:cover; display:block;
    }
    .right {
      width: 50%;
      padding: 60px 40px;
      text-align: center;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      height: 100%;
    }
    .right h2 {
      color: #1f4e79;
      font-size: 26px;
      min-height: 35px;
      line-height: 1.2;
    }
    .form-wrapper {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
      gap: 18px;
      margin: 20px 0;
    }
    form {
      display: flex;
      flex-direction: column;
      gap: 18px;
    }
    input {
      padding: 14px 16px;
      border:1px solid #ddd;
      border-radius:6px;
      font-size:15px;
      outline:none;
      height: 46px;
    }
    input:focus { border-color:#1f4e79; }
    button {
      padding:14px;
      background:#1f4e79;
      color:white;
      border:none;
      border-radius:6px;
      font-size:16px;
      cursor:pointer;
      height: 46px;
    }
    button:hover { background:#163b5e; }
    .links { margin-top: auto; padding-bottom: 10px; }
    .links a { color:#1f4e79; text-decoration:none; }
    .links a:hover { text-decoration:underline; }
    .links span { color:#ddd; margin:0 15px; }
    .error { color:red; margin-bottom:15px; font-size:14px; height: 20px; }

    /* 记住我一行样式统一 */
    .remember-row {
      display: flex;
      align-items: center;
      height: 46px;
      padding: 0 4px;
    }
    .remember-row input {
      height: auto;
      padding: 0;
    }
    /* 占位高度统一 */
    .placeholder {
      height: 46px;
      visibility: hidden;
    }
  </style>
</head>
<body>

<div class="box">
  <div class="card">
    <div class="left">
      <img src="photo/one.jpg" alt="贸易系统">
    </div>
    <div class="right">
      <h2>贸易管理系统 - 登录</h2>

      <div class="form-wrapper">
        <%
          String msg = (String) request.getAttribute("msg");
          if (msg != null && !msg.trim().isEmpty()) {
        %>
        <div class="error"><%= msg %></div>
        <% } %>

        <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
          <input name="username" placeholder="用户名" required value="${param.username}">
          <input name="password" type="password" placeholder="密码" required>
          <div class="remember-row">
            <input type="checkbox" name="remember" id="remember">
            <label for="remember" style="margin-left: 8px; font-size: 14px; color: #666;">记住我</label>
          </div>
          <button type="submit">登录</button>
        </form>
      </div>

      <div class="links">
        <a href="register.jsp">去注册</a>
        <span>|</span>
        <a href="news">返回首页</a>
      </div>
    </div>
  </div>
</div>

</body>
</html>