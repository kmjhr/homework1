<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>  <%-- 关键：补全fn标签库 --%>
<html>
<head>
    <title>员工端-询价列表</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: center; }
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:1000px;margin:20px auto;">
    <h2>所有询价单列表</h2>
    <table>
        <tr>
            <th>批次号</th>
            <th>用户</th>
            <th>总数量</th>
            <th>总预测价</th>
            <th>状态</th>
            <th>询价时间</th>
            <th>操作</th>
        </tr>
        <%-- 注意：这里用的是Servlet里传的变量名 inquiryList --%>
        <c:forEach var="item" items="${inquiryList}">
            <tr>
                <td>${item.batchNo}</td>
                <td>${item.username}</td>
                <td>${item.totalQuantity}</td>
                <td>${item.totalPrice}</td>
                <td>${item.status}</td>
                <td>${item.createTime}</td>
                <td>
                    <a href="staffInquiryDetail?batchNo=${item.batchNo}">查看详情</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>