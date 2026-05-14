<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>产品历史报价记录</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:1000px;margin:20px auto;">
    <h2>产品历史记录：${productName}</h2>
    
    <div style="margin-bottom: 20px;">
        <a href="productList" class="btn">← 返回产品列表</a>
    </div>

    <!-- 数据可视化统计看板 -->
    <c:if test="${not empty history}">
        <div style="display: flex; gap: 20px; margin-bottom: 30px;">
            <div style="flex: 1; background: #f0f7ff; padding: 20px; border-radius: 8px; border-left: 5px solid #2196F3;">
                <div style="color: #666; font-size: 0.9em;">平均成交价</div>
                <div style="font-size: 1.8em; font-weight: bold; color: #2196F3;">￥${avgPrice}</div>
            </div>
            <div style="flex: 1; background: #fff0f0; padding: 20px; border-radius: 8px; border-left: 5px solid #f44336;">
                <div style="color: #666; font-size: 0.9em;">最高/最低价</div>
                <div style="font-size: 1.2em; font-weight: bold;">
                    <span style="color: #f44336;">↑ ${maxPrice}</span> / 
                    <span style="color: #4CAF50;">↓ ${minPrice}</span>
                </div>
            </div>
            <div style="flex: 1; background: #f6fff0; padding: 20px; border-radius: 8px; border-left: 5px solid #4CAF50;">
                <div style="color: #666; font-size: 0.9em;">累计需求总量</div>
                <div style="font-size: 1.8em; font-weight: bold; color: #4CAF50;">${totalQuantity} <span style="font-size: 0.5em;">PCS</span></div>
            </div>
        </div>
    </c:if>

    <table border="1" cellpadding="8" cellspacing="0" width="100%" style="border-collapse: collapse; border-color: #eee;">
        <tr style="background: #eee;">
            <th>日期</th>
            <th>批次号</th>
            <th>客户/公司</th>
            <th>单价 (元)</th>
            <th>需求数量</th>
            <th>操作</th>
        </tr>
        <c:forEach items="${history}" var="item">
            <tr>
                <td>${item.create_time}</td>
                <td>${item.batch_no}</td>
                <td>${item.username} <c:if test="${not empty item.company}">[${item.company}]</c:if></td>
                <td style="color: red; font-weight: bold;">${item.unit_price}</td>
                <td>${item.quantity}</td>
                <td>
                    <a href="staffInquiryDetail?batchNo=${item.batch_no}">查看原始单据</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty history}">
            <tr>
                <td colspan="6" style="text-align: center; color: #999;">该产品暂无历史报价记录</td>
            </tr>
        </c:if>
    </table>
</div>
</body>
</html>
