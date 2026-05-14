<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>询价单审核</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        .main{width:1100px;margin:20px auto;}
        .box{border:1px solid #ccc;padding:20px;margin:10px 0;border-radius:8px;}
        table{border-collapse:collapse;width:100%;}
        th,td{border:1px solid #ccc;padding:8px;text-align:center;}
        input,textarea{padding:5px;width:80%;}
        .btn{padding:8px 16px;margin:5px;cursor:pointer;border:none;border-radius:4px;}
        .audit{background:green;color:white;}
        .reject{background:red;color:white;}
        .btn-small{padding:5px 10px;font-size:0.9em;text-decoration:none;border-radius:4px;}
        
        /* 弹窗样式 */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgb(0,0,0);
            background-color: rgba(0,0,0,0.4);
        }
        
        .modal-content {
            background-color: #fefefe;
            margin: 5% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
            max-width: 1000px;
            border-radius: 8px;
            max-height: 80vh;
            overflow-y: auto;
        }
        
        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
        }
        
        .close:hover,
        .close:focus {
            color: black;
            text-decoration: none;
            cursor: pointer;
        }
        
        .modal-header {
            padding: 10px 0;
            border-bottom: 1px solid #ddd;
            margin-bottom: 20px;
        }
        
        .modal-body {
            padding: 10px 0;
        }
        
        .reference-buttons {
            margin: 15px 0;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
        }
        
        .reference-buttons button {
            margin: 0 10px 10px 0;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            background: #2196f3;
            color: white;
            cursor: pointer;
        }
        
        .reference-buttons button:hover {
            background: #1976d2;
        }
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="main">
    <div class="box">
        <h3>询价单详情 - 审核处理</h3>
        <p>批次号：${batch.batch_no} &nbsp;&nbsp; 用户：${batch.username} &nbsp;&nbsp; 状态：<c:choose><c:when test="${batch.handle_status == '待审核' || batch.handle_status == '待报价' || batch.handle_status == '未处理'}">待处理</c:when><c:otherwise>${batch.handle_status}</c:otherwise></c:choose></p>
        <p>用户备注：${batch.user_remark}</p>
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
        <h3>总预测价：${batch.total_price} 元</h3>
    </div>

    <div class="box">
        <h4>报价与审核</h4>
        
        <div class="reference-buttons">
            <h5>参考报价</h5>
            <button onclick="openHistoryModal()">查看历史报价库</button>
            <button onclick="openFavoriteModal()">查看收藏报价库</button>
        </div>
        
        <form action="staffInquiryDetail" method="post" enctype="multipart/form-data">
            <input type="hidden" name="batchNo" value="${batch.batch_no}">

            <p>最终报价：<input type="number" step="0.01" name="staff_price" value="${batch.total_price}" required style="padding: 10px; border: 1px solid #ddd; border-radius: 4px;"></p>
            <p>员工备注：<textarea name="staff_remark" rows="3" placeholder="填写审核备注" style="padding: 10px; border: 1px solid #ddd; border-radius: 4px;"></textarea></p>
            <p>上传文件：<input type="file" name="file" accept=".pdf,.docx,.doc,.zip,.jpg,.png,.jpeg"></p>
            <p>
                <label style="color: #e65100; font-weight: bold; cursor: pointer; background: #fff3e0; padding: 10px; border-radius: 4px; border: 1px solid #ffe0b2; display: inline-flex; align-items: center; gap: 8px;">
                    <input type="checkbox" name="isHistory" value="1" style="margin: 0;"> 收藏
                </label>
            </p>

            <button type="submit" name="action" value="audit" class="btn audit">通过审核</button>
            <button type="submit" name="action" value="reject" class="btn reject">打回询价</button>
        </form>
    </div>
</div>

<!-- 历史报价库弹窗 -->
<div id="historyModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <span class="close" onclick="closeHistoryModal()">&times;</span>
            <h3>历史报价库</h3>
        </div>
        <div class="modal-body">
            <iframe src="historyInquiryList" width="100%" height="500px" frameborder="0"></iframe>
        </div>
    </div>
</div>

<!-- 收藏报价库弹窗 -->
<div id="favoriteModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <span class="close" onclick="closeFavoriteModal()">&times;</span>
            <h3>收藏报价库</h3>
        </div>
        <div class="modal-body">
            <iframe src="favoriteInquiryList" width="100%" height="500px" frameborder="0"></iframe>
        </div>
    </div>
</div>

<script>
    // 打开历史报价库弹窗
    function openHistoryModal() {
        document.getElementById('historyModal').style.display = 'block';
    }
    
    // 关闭历史报价库弹窗
    function closeHistoryModal() {
        document.getElementById('historyModal').style.display = 'none';
    }
    
    // 打开收藏报价库弹窗
    function openFavoriteModal() {
        document.getElementById('favoriteModal').style.display = 'block';
    }
    
    // 关闭收藏报价库弹窗
    function closeFavoriteModal() {
        document.getElementById('favoriteModal').style.display = 'none';
    }
    
    // 点击弹窗外部关闭
    window.onclick = function(event) {
        var historyModal = document.getElementById('historyModal');
        var favoriteModal = document.getElementById('favoriteModal');
        
        if (event.target == historyModal) {
            historyModal.style.display = 'none';
        }
        
        if (event.target == favoriteModal) {
            favoriteModal.style.display = 'none';
        }
    }
</script>
</body>
</html>