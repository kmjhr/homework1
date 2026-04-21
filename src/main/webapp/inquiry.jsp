<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>询价报价中心</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        .main{width:1000px;margin:20px auto;}
        .box{border:1px solid #ccc;padding:20px;margin-bottom:20px;}
        table{border-collapse:collapse;width:100%;}
        th,td{border:1px solid #ccc;padding:8px;text-align:center;}
        .product-row{display:flex;align-items:center;margin:10px 0;gap:10px;}
        .del-btn{background:red;color:white;border:none;padding:5px 10px;cursor:pointer;}
        .add-btn{background:green;color:white;border:none;padding:8px 15px;cursor:pointer;margin:10px 0;}
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="main">
    <div class="box">
        <h3>提交询价</h3>
        <form action="inquiry" method="post">
            <div id="product-container">
                <div class="product-row">
                    产品名称：
                    <select name="product_name[]" required>
                        <option value="">-- 请选择产品 --</option>
                        <c:forEach var="pname" items="${productNames}">
                            <option value="${pname}">${pname}</option>
                        </c:forEach>
                    </select>
                    数量：<input name="quantity[]" type="number" min="1" required>
                    <button type="button" class="del-btn">删除</button>
                </div>
            </div>
            <div style="margin:10px 0;">
                备注：<textarea name="user_remark" rows="3" cols="50" placeholder="可选：填写询价备注（如交货时间、特殊要求）"></textarea>
            </div>
            <button type="button" class="add-btn" onclick="addProductRow()">新增产品</button>
            <br><br>
            <!-- 放在 提交按钮 上面 -->

            <button>提交并生成预测价</button>
        </form>
    </div>

    <div class="box">
        <h3>我的询价单（按批次展示，同一批合并为一条）</h3>
        <table>
            <tr>
                <th>批次号</th>
                <th>总数量</th>
                <th>总预测价</th>
                <th>状态</th>
                <th>操作</th>
            </tr>
            <c:forEach var="item" items="${list}">
                <tr>
                    <td>${item.batch_no}</td>
                    <td>${item.total_quantity}</td>
                    <td>${item.total_price}</td>
                    <td>${item.status}</td>
                    <td>
                            <%-- 新增：查看详情按钮 --%>
                        <a href="inquiryDetail?batchNo=${item.batch_no}">查看详情</a>
                        <c:if test="${item.status == '待报价'}">
                            <a href="inquiry?type=cancel&batchNo=${item.batch_no}"
                               onclick="return confirm('确定撤销该批次询价吗？')" style="margin-left:10px;">撤销询价</a>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</div>

<script>
    function addProductRow() {
        const container = document.getElementById("product-container");
        const firstRow = container.querySelector(".product-row");
        const newRow = firstRow.cloneNode(true);
        newRow.querySelector("select").value = "";
        newRow.querySelector("input").value = "";
        newRow.querySelector(".del-btn").onclick = function() {
            if (container.children.length > 1) container.removeChild(newRow);
            else alert("至少保留一行产品！");
        };
        container.appendChild(newRow);
    }
    document.querySelectorAll(".del-btn").forEach(btn => {
        btn.onclick = function() {
            const row = btn.parentElement;
            const container = document.getElementById("product-container");
            if (container.children.length > 1) container.removeChild(row);
            else alert("至少保留一行产品！");
        };
    });
</script>
</body>
</html>