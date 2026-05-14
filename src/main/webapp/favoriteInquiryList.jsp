<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>收藏报价库</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:1100px;margin:20px auto;">
    <h2>收藏报价库</h2>

    <div style="background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
        <form action="favoriteInquiryList" method="get" style="display: flex; gap: 10px; align-items: center;">
            <input type="text" name="keyword" placeholder="在收藏库中搜索批次号/用户名..." value="${keyword}"
                   style="flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
            <button type="submit" class="btn">搜索</button>
            <a href="favoriteInquiryList" class="btn" style="background: #909399;">重置</a>
        </form>
    </div>

    <div style="margin: 15px 0; display: flex; justify-content: space-between; align-items: center;">
        <span style="color: #666;">库内共计 <strong>${favoriteList.size()}</strong> 条收藏记录</span>
    </div>

    <table border="1" cellpadding="8" cellspacing="0" width="100%">
        <tr style="background: #fff3e0;">
                <th>批次号</th>
                <th>用户</th>
                <th>总数量</th>
                <th>预测总价</th>
                <th>来源</th>
                <th>时间</th>
                <th>操作</th>
            </tr>
            <c:forEach var="item" items="${favoriteList}">
                <tr>
                    <td>${item.batchNo}</td>
                    <td>${item.username}</td>
                    <td>${item.totalQuantity}</td>
                    <td>${item.totalPrice}</td>
                    <td>
                        <c:choose>
                            <c:when test="${item.source == 'Excel导入'}">
                                <span style="background: #e1f5fe; color: #01579b; padding: 2px 6px; border-radius: 4px; font-size: 0.85em;">导入</span>
                            </c:when>
                            <c:otherwise>
                                <span style="background: #f1f8e9; color: #33691e; padding: 2px 6px; border-radius: 4px; font-size: 0.85em;">系统</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>${item.createTime}</td>
                <td>
                    <a href="historyInquiryDetail?batchNo=${item.batchNo}" class="btn-small">查看明细</a>
                    <a href="favoriteAction?batchNo=${item.batchNo}&type=remove" class="btn-small" style="background: #f44336; color: white;" onclick="return confirm('确定从收藏库移除吗？')">取消收藏</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
