<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<html>
<head>
    <title>询价处理</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:1100px;margin:20px auto;">
    <h2>询价处理</h2>

    <div style="background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
        <form action="staffInquiryList" method="get" style="display: flex; gap: 10px; align-items: center;">
            <input type="text" name="keyword" value="${keyword}" placeholder="搜索批次号/用户名..." style="flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
            <select name="status" style="padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                <option value="">全部状态</option>
                <option value="待审核" ${status == '待审核' ? 'selected' : ''}>待处理</option>
                <option value="待报价" ${status == '待报价' ? 'selected' : ''}>待处理</option>
                <option value="未处理" ${status == '未处理' ? 'selected' : ''}>待处理</option>
                <option value="已报价" ${status == '已报价' ? 'selected' : ''}>已报价</option>
                <option value="已拒绝" ${status == '已拒绝' ? 'selected' : ''}>已拒绝</option>
                <option value="已打回" ${status == '已打回' ? 'selected' : ''}>已拒绝</option>
            </select>
            <button type="submit" class="btn">搜索</button>
            <a href="staffInquiryList" class="btn" style="background: #909399;">重置</a>
        </form>
    </div>


    <div style="margin: 15px 0; display: flex; justify-content: space-between; align-items: center;">
        <span style="color: #666;">待处理询价单共计 <strong>${inquiryList.size()}</strong> 条记录</span>
    </div>

    <table border="1" cellpadding="8" cellspacing="0" width="100%">
        <tr style="background: #e3f2fd;">
            <th>批次号</th>
            <th>用户</th>
            <th>总数量</th>
            <th>总预测价</th>
            <th>状态</th>
            <th>询价时间</th>
            <th>操作</th>
        </tr>
        <c:forEach var="item" items="${inquiryList}">
            <tr>
                <td>${item.batchNo}</td>
                <td>${item.username}</td>
                <td>${item.totalQuantity}</td>
                <td>${item.totalPrice}</td>
                <td>
                    <c:choose>
                        <c:when test="${item.status == '待审核' || item.status == '待报价' || item.status == '未处理'}">
                            <span style="background: #fff3e0; color: #e65100; padding: 2px 6px; border-radius: 4px; font-size: 0.85em;">待处理</span>
                        </c:when>
                        <c:when test="${item.status == '已报价'}">
                            <span style="background: #f1f8e9; color: #33691e; padding: 2px 6px; border-radius: 4px; font-size: 0.85em;">已报价</span>
                        </c:when>
                        <c:when test="${item.status == '已拒绝' || item.status == '已打回'}">
                            <span style="background: #ffebee; color: #c62828; padding: 2px 6px; border-radius: 4px; font-size: 0.85em;">已拒绝</span>
                        </c:when>
                        <c:otherwise>
                            <span style="background: #e3f2fd; color: #1976d2; padding: 2px 6px; border-radius: 4px; font-size: 0.85em;">${item.status}</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${item.createTime}</td>
                <td>
                    <a href="staffInquiryDetail?batchNo=${item.batchNo}" class="btn-small">查看详情</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>