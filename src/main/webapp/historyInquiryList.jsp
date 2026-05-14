<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>历史报价库</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:1100px;margin:20px auto;">
    <h2>历史报价库</h2>

    <div style="background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
        <form action="historyInquiryList" method="get" style="display: flex; gap: 10px; align-items: center;">
            <input type="text" name="keyword" placeholder="在历史库中搜索批次号/用户名..." value="${param.keyword}"
                   style="flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
            <button type="submit" class="btn">搜索</button>
            <a href="historyInquiryList" class="btn" style="background: #909399;">重置</a>
        </form>
    </div>

    <div style="background: #e3f2fd; padding: 20px; border-radius: 8px; margin-bottom: 20px; border: 1px dashed #2196f3;">
        <div style="display: flex; flex-wrap: wrap; gap: 20px; margin-bottom: 20px;">
            <form action="inquiryImport" method="post" enctype="multipart/form-data" style="display: flex; align-items: center; gap: 15px; flex-wrap: wrap;">
                <strong style="color: #1976d2;">批量导入历史报价:</strong>
                <input type="file" name="excelFile" accept=".xlsx, .xls" required style="padding: 5px;">
                <button type="submit" class="btn" style="background: #2196f3;">导入 Excel</button>
                <a href="fileDownload?filename=%E6%A8%A1%E6%9D%BF.xlsx" class="btn" style="background: #ff9800; color: white;">下载模板</a>
                <span style="font-size: 0.85em; color: #555;">(支持 .xlsx/.xls 格式)</span>
            </form>
            <a href="historyAdd.jsp" class="btn" style="background: #4caf50; color: white; align-self: center;">单条添加</a>
        </div>
        <form action="historyBatchDelete" method="post" style="margin-top: 15px; display: flex; align-items: center; gap: 15px; flex-wrap: wrap;">
            <strong style="color: #c62828;">批量删除选中记录:</strong>
            <input type="text" name="batchNos" placeholder="输入批次号，多个用逗号分隔" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px; width: 300px;">
            <button type="submit" class="btn btn-danger" onclick="return confirm('确定要删除这些记录吗？')">批量删除</button>
        </form>
    </div>

    <div style="margin: 15px 0; display: flex; justify-content: space-between; align-items: center;">
        <span style="color: #666;">历史库共计 <strong>${historyList.size()}</strong> 条记录</span>
        <div style="background: #fff3e0; padding: 10px; border-radius: 4px; border: 1px solid #ffe0b2; font-size: 0.9em; color: #e65100;">
            本库展示所有已报价单据。可通过"单条添加"新增记录，点击"查看明细"可修改或删除记录。
        </div>
    </div>

    <form action="historyBatchDownload" method="post" id="batchDownloadForm">
    <table border="1" cellpadding="8" cellspacing="0" width="100%">
        <tr style="background: #e3f2fd;">
            <th style="width: 50px;"><input type="checkbox" id="selectAll" onclick="selectAllCheckboxes(this)"></th>
            <th>批次号</th>
            <th>用户</th>
            <th>总数量</th>
            <th>预测总价</th>
            <th>来源</th>
            <th>时间</th>
            <th>操作</th>
        </tr>
        <c:forEach var="item" items="${historyList}">
            <tr>
                <td><input type="checkbox" name="batchNos" value="${item.batchNo}"></td>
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
                    <a href="historyDelete?batchNo=${item.batchNo}" class="btn-small btn-danger" onclick="return confirm('确定删除该报价吗？')">删除</a>
                    <c:choose>
                        <c:when test="${item.isFavorite == 1}">
                            <a href="favoriteAction?batchNo=${item.batchNo}&type=remove" class="btn-small" style="background: #909399; color: white;" onclick="return confirm('确定取消收藏该报价吗？')">取消收藏</a>
                        </c:when>
                        <c:otherwise>
                            <a href="favoriteAction?batchNo=${item.batchNo}&type=add" class="btn-small" style="background: #FF9800; color: white;" onclick="return confirm('确定收藏该报价吗？')">收藏</a>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
    <div style="margin-top: 20px; display: flex; justify-content: flex-start;">
        <button type="submit" class="btn" style="background: #2196f3; color: white;" onclick="return validateDownloadForm()">批量下载选中记录</button>
    </div>
    </form>

    <script>
        function selectAllCheckboxes(checkbox) {
            var checkboxes = document.getElementsByName('batchNos');
            for (var i = 0; i < checkboxes.length; i++) {
                checkboxes[i].checked = checkbox.checked;
            }
        }

        function validateDownloadForm() {
            var checkboxes = document.getElementsByName('batchNos');
            var checked = false;
            for (var i = 0; i < checkboxes.length; i++) {
                if (checkboxes[i].checked) {
                    checked = true;
                    break;
                }
            }
            if (!checked) {
                alert('请至少选择一条记录');
                return false;
            }
            return true;
        }
    </script>
</div>
</body>
</html>
