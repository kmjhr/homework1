<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>询价单审核</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        .main{width:1000px;margin:20px auto;}
        .box{border:1px solid #ccc;padding:20px;margin:10px 0;}
        table{border-collapse:collapse;width:100%;}
        th,td{border:1px solid #ccc;padding:8px;text-align:center;}
        input,textarea{padding:5px;width:80%;}
        .btn{padding:8px 16px;margin:5px;cursor:pointer;}
        .audit{background:green;color:white;border:none;}
        .reject{background:red;color:white;border:none;}
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="main">
    <div class="box">
        <h3>询价单详情 - 审核处理</h3>
        <p>批次号：${batch.batch_no} &nbsp;&nbsp; 用户：${batch.username} &nbsp;&nbsp; 状态：${batch.handle_status}</p>
        <p>用户备注：${batch.user_remark}</p>
    </div>

    <div class="box">
        <h4>产品明细</h4>
        <table>
            <tr>
                <th>产品名称</th><th>数量</th><th>标准单价</th><th>小计</th>
            </tr>
            <c:forEach items="${items}" var="item">
                <tr>
                    <td>${item.product_name}</td>
                    <td>${item.quantity}</td>
                    <td>${item.unit_price}</td>
                    <td>${item.total_price}</td>
                </tr>
            </c:forEach>
        </table>
        <h3>总预测价：${batch.total_price} 元</h3>
    </div>

    <div class="box">
        <h4>报价与审核</h4>
        <form action="staffInquiryDetail" method="post" enctype="multipart/form-data">
            <input type="hidden" name="batchNo" value="${batch.batch_no}">

            <p>最终报价：<input type="number" step="0.01" name="staff_price" value="${batch.total_price}" required></p>
            <p>员工备注：<textarea name="staff_remark" rows="3" placeholder="填写审核备注"></textarea></p>
            <p>上传文件：<input type="file" name="file" accept=".pdf,.docx,.doc,.zip,.jpg,.png,.jpeg"></p>

            <button type="submit" name="action" value="audit" class="btn audit">通过审核</button>
            <button type="submit" name="action" value="reject" class="btn reject">打回询价</button>
        </form>
    </div>
</div>
</body>
</html>