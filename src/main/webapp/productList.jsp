<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>产品列表</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:1000px;margin:0 auto;">
    <h2>产品列表</h2>

    <c:if test="${loginRole == 'staff'}">
        <a href="${pageContext.request.contextPath}/productAdd.jsp">添加产品</a>
    </c:if>

    <table border="1" cellpadding="8" cellspacing="0" width="100%">
        <tr>
            <th>产品名</th>
            <th>价格</th>
            <th>操作</th>
        </tr>
        <c:forEach var="p" items="${list}">
            <tr>
                <td>${p.pname}</td>
                <td>${p.price}</td>
                <td>
                    <a href="productDetail?id=${p.id}">详情</a>
                    <c:if test="${loginRole == 'staff'}">
                        <a href="productEdit?id=${p.id}">编辑</a>
                        <a href="productDelete?id=${p.id}" onclick="return confirm('确定删除？')">删除</a>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
    </table>=
</div>
</body>
</html>