<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><title>编辑产品</title><link rel="stylesheet" href="css/common.css"></head>
<body>
<%@ include file="header.jsp" %>
<div style="width:600px;margin:20px auto;">
    <h2>编辑产品</h2>
    <form action="productEdit" method="post">
        <input type="hidden" name="id" value="${product.id}">
        名称：<input name="pname" value="${product.pname}" required><br><br>
        价格：<input name="price" value="${product.price}" required><br><br>
        规格：<input name="specs" value="${product.specs}"><br><br>
        图片：<input name="photo" value="${product.photo}"><br><br>
        介绍：<textarea name="intro" rows="5" cols="30">${product.intro}</textarea><br><br>
        <button type="submit">保存修改</button>
    </form>
</div>
</body>
</html>