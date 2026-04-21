<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head><title>员工报价管理</title>
  <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:1000px;margin:20px auto;">
  <h2>待报价询价单</h2>
  <table border="1" cellpadding="8" cellspacing="0" width="100%">
    <tr>
      <th>用户</th>
      <th>产品</th>
      <th>预测价</th>
      <th>填写报价</th>
    </tr>
    <c:forEach var="item" items="${list}">
      <tr>
        <td>${item.username}</td>
        <td>${item.product_name}</td>
        <td>${item.predict_price}</td>
        <td>
          <form action="companyPrice" method="post" style="margin:0;">
            <input type="hidden" name="id" value="${item.id}">
            <input name="company_price" type="number" step="0.01" placeholder="输入报价" required>
            <button type="submit">确认报价</button>
          </form>
        </td>
      </tr>
    </c:forEach>
  </table>
</div>
</body>
</html>