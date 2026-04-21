<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>注册</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<h2>注册</h2>
<form action="${pageContext.request.contextPath}/RegisterServlet" method="post">
    用户名：<input name="username"><br>
    密码：<input name="password" type="password"><br>
    <button type="submit">注册</button>
</form>
</body>
</html>