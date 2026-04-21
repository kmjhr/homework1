<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>添加产品</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:600px;margin:20px auto;">
    <h2>添加产品</h2>
    <form action="productAdd" method="post">
        名称：<input name="pname" required><br><br>
        价格：<input name="price" type="number" step="0.01" required><br><br>
        介绍：<textarea name="intro" rows="5" cols="30"></textarea><br><br>
        <button type="submit">保存</button>
    </form>
</div>
</body>
</html>