<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>询价报价中心</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        :root {
            --primary-color: #2563eb;
            --primary-dark: #1d4ed8;
            --success-color: #10b981;
            --danger-color: #ef4444;
            --warning-color: #f59e0b;
            --bg-color: #f8fafc;
            --card-bg: #ffffff;
            --text-primary: #1f2937;
            --text-secondary: #6b7280;
            --border-color: #e5e7eb;
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        body {
            background: var(--bg-color);
            margin: 0;
            font-family: 'PingFang SC', 'Microsoft YaHei', sans-serif;
        }

        .main {
            max-width: 1000px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .box {
            background: var(--card-bg);
            border-radius: 16px;
            padding: 30px;
            margin-bottom: 24px;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border-color);
        }

        .box-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 24px;
            position: relative;
            padding-bottom: 12px;
            border-bottom: 3px solid var(--primary-color);
            display: inline-block;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .product-row {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 16px;
            background: #f8fafc;
            border-radius: 12px;
            margin-bottom: 12px;
            transition: all 0.3s;
        }

        .product-row:hover {
            background: #f1f5f9;
            box-shadow: var(--shadow-sm);
        }

        .form-label {
            font-size: 14px;
            font-weight: 500;
            color: var(--text-secondary);
            min-width: 70px;
            white-space: nowrap;
        }

        .form-select {
            padding: 10px 16px;
            border: 2px solid var(--border-color);
            border-radius: 8px;
            font-size: 14px;
            color: var(--text-primary);
            background: white;
            min-width: 200px;
            transition: all 0.3s;
            cursor: pointer;
        }

        .form-select:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .form-input {
            padding: 10px 16px;
            border: 2px solid var(--border-color);
            border-radius: 8px;
            font-size: 14px;
            color: var(--text-primary);
            min-width: 120px;
            transition: all 0.3s;
        }

        .form-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .form-textarea {
            padding: 12px 16px;
            border: 2px solid var(--border-color);
            border-radius: 8px;
            font-size: 14px;
            color: var(--text-primary);
            width: 100%;
            max-width: 400px;
            min-height: 80px;
            resize: vertical;
            transition: all 0.3s;
            box-sizing: border-box;
        }

        .form-textarea:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            gap: 8px;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            color: white;
            box-shadow: 0 4px 14px 0 rgba(37, 99, 235, 0.4);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px 0 rgba(37, 99, 235, 0.5);
        }

        .btn-success {
            background: linear-gradient(135deg, var(--success-color) 0%, #059669 100%);
            color: white;
            box-shadow: 0 4px 14px 0 rgba(16, 185, 129, 0.4);
        }

        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px 0 rgba(16, 185, 129, 0.5);
        }

        .btn-danger {
            background: linear-gradient(135deg, var(--danger-color) 0%, #dc2626 100%);
            color: white;
            padding: 8px 16px;
            box-shadow: 0 4px 14px 0 rgba(239, 68, 68, 0.4);
        }

        .btn-danger:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px 0 rgba(239, 68, 68, 0.5);
        }

        .btn-text {
            background: transparent;
            color: var(--primary-color);
            padding: 6px 12px;
        }

        .btn-text:hover {
            background: rgba(37, 99, 235, 0.1);
        }

        .table-container {
            overflow-x: auto;
            border-radius: 12px;
            overflow: hidden;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            background: white;
        }

        th {
            background: linear-gradient(135deg, #1e3a5f 0%, #0f172a 100%);
            color: white;
            padding: 14px 16px;
            font-weight: 600;
            font-size: 14px;
            text-align: center;
            white-space: nowrap;
        }

        td {
            padding: 14px 16px;
            text-align: center;
            border-bottom: 1px solid var(--border-color);
            font-size: 14px;
            color: var(--text-primary);
        }

        tr:hover td {
            background: #f8fafc;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-pending {
            background: rgba(245, 158, 11, 0.1);
            color: var(--warning-color);
        }

        .status-done {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success-color);
        }

        .action-links {
            display: flex;
            gap: 12px;
            justify-content: center;
        }

        .action-link {
            color: var(--primary-color);
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            padding: 6px 12px;
            border-radius: 6px;
            transition: all 0.3s;
        }

        .action-link:hover {
            background: rgba(37, 99, 235, 0.1);
        }

        .action-link.danger {
            color: var(--danger-color);
        }

        .action-link.danger:hover {
            background: rgba(239, 68, 68, 0.1);
        }
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="main">
    <div class="box">
        <h3 class="box-title">提交询价</h3>
        <form action="inquiry" method="post">
            <div id="product-container">
                <div class="product-row">
                    <span class="form-label">产品名称：</span>
                    <select name="product_name[]" class="form-select" required>
                        <option value="">-- 请选择产品 --</option>
                        <c:forEach var="pname" items="${productNames}">
                            <option value="${pname}">${pname}</option>
                        </c:forEach>
                    </select>
                    <span class="form-label">数量：</span>
                    <input name="quantity[]" type="number" min="1" class="form-input" required>
                    <button type="button" class="btn btn-danger">删除</button>
                </div>
            </div>
            <div class="form-group">
                <span class="form-label">备注：</span>
                <textarea name="user_remark" class="form-textarea" placeholder="可选：填写询价备注（如交货时间、特殊要求）"></textarea>
            </div>
            <button type="button" class="btn btn-success" onclick="addProductRow()">新增产品</button>
            <br><br>
            <button type="submit" class="btn btn-primary">提交并生成预测价</button>
        </form>
    </div>

    <div class="box">
        <h3 class="box-title">我的询价单（按批次展示，同一批合并为一条）</h3>
        <div class="table-container">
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
                        <td>¥${item.total_price}</td>
                        <td>
                            <span class="status-badge ${item.status == '待报价' ? 'status-pending' : 'status-done'}">
                                ${item.status}
                            </span>
                        </td>
                        <td>
                            <div class="action-links">
                                <a href="inquiryDetail?batchNo=${item.batch_no}" class="action-link">查看详情</a>
                                <c:if test="${item.status == '待报价'}">
                                    <a href="inquiry?type=cancel&batchNo=${item.batch_no}"
                                       onclick="return confirm('确定撤销该批次询价吗？')" class="action-link danger">撤销询价</a>
                                </c:if>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </div>
</div>

<script>
    function addProductRow() {
        const container = document.getElementById("product-container");
        const firstRow = container.querySelector(".product-row");
        const newRow = firstRow.cloneNode(true);
        newRow.querySelector("select").value = "";
        newRow.querySelector("input").value = "";
        newRow.querySelector(".btn-danger").onclick = function() {
            if (container.children.length > 1) container.removeChild(newRow);
            else alert("至少保留一行产品！");
        };
        container.appendChild(newRow);
    }
    document.querySelectorAll(".btn-danger").forEach(btn => {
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