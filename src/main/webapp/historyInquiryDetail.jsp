<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>历史报价详情</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        .main{width:1100px;margin:20px auto;}
        .box{border:1px solid #ccc;padding:20px;margin:10px 0;border-radius:8px;}
        table{border-collapse:collapse;width:100%;}
        th,td{border:1px solid #ccc;padding:8px;text-align:center;}
        .btn{padding:8px 16px;margin:5px;cursor:pointer;border:none;border-radius:4px;background:#909399;color:white;text-decoration:none;display:inline-block;}
        .btn:hover{background:#78909c;}
        .btn-danger{background:#f44336;}
        .btn-danger:hover{background:#d32f2f;}
        .btn-primary{background:#2196f3;}
        .btn-primary:hover{background:#1976d2;}
        input,textarea,select{padding:8px;border:1px solid #ddd;border-radius:4px;}
        .form-group{margin:15px 0;}
        .form-group label{display:inline-block;width:100px;}
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="main">
    <div class="box">
        <h3>历史报价详情</h3>
        <p>批次号：${batch.batch_no} &nbsp;&nbsp; 用户：${batch.username} &nbsp;&nbsp; 状态：${batch.handle_status}</p>
    </div>

    <div class="box">
        <h4>产品明细</h4>
        <table>
            <tr style="background: #e3f2fd;">
                <th>产品名称</th><th>数量</th><th>预测单价</th><th>小计</th><th>历史参考 (低/高/均)</th>
            </tr>
            <c:forEach items="${items}" var="item">
                <tr>
                    <td>${item.product_name}</td>
                    <td>${item.quantity}</td>
                    <td>${item.unit_price}</td>
                    <td>${item.total_price}</td>
                    <td>
                        <c:if test="${not empty item.history_min}">
                            <span style="color: #666; font-size: 0.9em;">
                                ${item.history_min} / ${item.history_max} / ${item.history_avg}
                            </span>
                        </c:if>
                        <c:if test="${empty item.history_min or item.history_min == 0}">
                            <span style="color: #999; font-size: 0.9em;">暂无历史</span>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </table>
        <h3>总报价：${batch.total_price} 元</h3>
    </div>

    <div class="box">
        <h4>修改报价信息</h4>
        <form action="historyInquiryDetail" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="batchNo" value="${batch.batch_no}">
            <div class="form-group">
                <label>最终报价：</label>
                <input type="number" step="0.01" name="staff_price" value="${batch.staff_price}" required style="width:200px;">
            </div>
            <div class="form-group">
                <label>员工备注：</label>
                <textarea name="staff_remark" rows="3" style="width:400px;">${batch.staff_remark}</textarea>
            </div>
            <button type="submit" class="btn btn-primary">保存修改</button>
        </form>
    </div>

    <div class="box">
        <h4>删除操作</h4>
        <p style="color: #f44336; margin-bottom: 15px;">注意：删除后无法恢复，请谨慎操作！</p>
        <form action="historyInquiryDetail" method="post" onsubmit="return confirm('确定要删除该报价记录吗？');">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="batchNo" value="${batch.batch_no}">
            <button type="submit" class="btn btn-danger">删除此报价</button>
        </form>
    </div>

    <div class="box">
        <a href="historyInquiryList" class="btn">返回历史报价库</a>
        <c:choose>
            <c:when test="${batch.isFavorite == 1}">
                <a href="favoriteAction?batchNo=${batch.batch_no}&type=remove" class="btn" style="background: #909399;" onclick="return confirm('确定取消收藏该报价吗？')">取消收藏</a>
            </c:when>
            <c:otherwise>
                <a href="favoriteAction?batchNo=${batch.batch_no}&type=add" class="btn" style="background: #FF9800;" onclick="return confirm('确定收藏该报价吗？')">收藏</a>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>