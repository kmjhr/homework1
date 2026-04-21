<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><title>产品详情</title><link rel="stylesheet" href="css/common.css"></head>
<body>
<%@ include file="header.jsp" %>
<div style="width:800px;margin:0 auto;">
  <h2>${product.pname}</h2>
  <p>价格：${product.price}</p>
  <p>介绍：${product.intro}</p>
  <br>
  <a href="productList">返回列表</a>
</div>
</body>
</html>