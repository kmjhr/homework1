<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>询价单详情</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        .main{width:900px;margin:30px auto;}
        .box{border:1px solid #666;padding:25px;border-radius:5px;}
        .title{text-align:center;font-size:20px;font-weight:bold;margin-bottom:20px;}
        .info{margin:10px 0;font-size:16px;}
        table{border-collapse:collapse;width:100%;margin-top:15px;}
        th,td{border:1px solid #666;padding:10px;text-align:center;}
        .total{text-align:right;font-size:17px;font-weight:bold;margin-top:15px;}
        .back{margin-top:20px;display:inline-block;padding:8px 16px;background:#409EFF;color:white;text-decoration:none;border-radius:3px;}
        .remark{background:#f5f5f5;padding:10px;border-radius:5px;margin:10px 0;}
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="main">
    <div class="box">
        <div class="title">询价单详情</div>

        <!-- 批次基础信息 -->
        <div class="info">批次号：${batch.batch_no}</div>
        <div class="info">询价人：${batch.username}</div>
        <div class="info">询价时间：${batch.create_time}</div>
        <div class="info">处理状态：${batch.handle_status}</div>
        <div class="info">当前状态：${batch.status}</div>

        <!-- 用户备注 -->
        <div class="remark">
            <b>我的备注：</b>${empty batch.user_remark ? '无备注' : batch.user_remark}
        </div>

        <!-- 员工回复信息（报价+备注+文件） -->
        <div class="remark" style="background:#e6f7ff;">
            <b>员工报价：</b>${empty batch.staff_price ? '未报价' : batch.staff_price} 元<br>
            <b>员工备注：</b>${empty batch.staff_remark ? '未备注' : batch.staff_remark}<br>
            <b>上传文件：</b>
            <c:if test="${not empty batch.file_path}">
                <a href="fileDownload?filename=${batch.file_path}&dir=upload" target="_blank">点击下载</a>
            </c:if>
            <c:if test="${empty batch.file_path}">
                无文件
            </c:if>
        </div>

        <!-- 产品明细表格 -->
        <table>
            <tr>
                <th>产品名称</th>
                <th>采购数量</th>
                <th>单价（元）</th>
                <th>产品小计（元）</th>
            </tr>
            <c:forEach var="item" items="${itemList}">
                <tr>
                    <td>${item.product_name}</td>
                    <td>${item.quantity}</td>
                    <td>${item.unit_price}</td>
                    <td>${item.total_price}</td>
                </tr>
            </c:forEach>
        </table>

        <!-- 总价格 -->
        <div class="total">
            总数量：${batch.total_quantity} 件　|　总预测价：${batch.total_price} 元
        </div>

        <!-- 返回按钮 -->
        <a href="userCenter" class="back">返回询价列表</a>
    </div>
</div>
</body>
</html>