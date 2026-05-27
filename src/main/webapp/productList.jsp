<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>产品中心</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:1100px;margin:20px auto;">
    <h2>产品中心</h2>

    <div style="background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
        <form action="productList" method="get" style="display: flex; gap: 10px; align-items: center;">
            <select name="category" onchange="this.form.submit()" style="padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                <option value="all" ${empty param.category || param.category == 'all' ? 'selected' : ''}>全部产品</option>
                <option value="bolt" ${param.category == 'bolt' ? 'selected' : ''}>螺栓类</option>
                <option value="nut" ${param.category == 'nut' ? 'selected' : ''}>螺母类</option>
                <option value="washer" ${param.category == 'washer' ? 'selected' : ''}>垫圈类</option>
                <option value="tool" ${param.category == 'tool' ? 'selected' : ''}>工具类</option>
            </select>
            <input type="text" name="keyword" value="${keyword}" placeholder="搜索产品名称..." style="flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
            <div style="display: flex; align-items: center; gap: 8px;">
                <input type="number" name="minPrice" value="${minPrice}" placeholder="最小" style="padding: 10px; border: 1px solid #ddd; border-radius: 4px; width: 80px;">
                <span style="color: #666;">-</span>
                <input type="number" name="maxPrice" value="${maxPrice}" placeholder="最大" style="padding: 10px; border: 1px solid #ddd; border-radius: 4px; width: 80px;">
            </div>
            <button type="submit" class="btn">搜索</button>
            <a href="productList" class="btn" style="background: #909399;">重置</a>
        </form>
    </div>

    <c:if test="${loginRole == 'staff'}">
        <div style="background: #e3f2fd; padding: 20px; border-radius: 8px; margin-bottom: 20px; border: 1px dashed #2196f3;">
            <form action="productImport" method="post" enctype="multipart/form-data" style="display: flex; gap: 15px; align-items: center; flex-wrap: wrap;">
                <strong style="color: #1976d2;">批量导入产品:</strong>
                <input type="file" name="file" accept=".xlsx, .xls" required style="padding: 5px;">
                <button type="submit" class="btn" style="background: #2196f3;">导入 Excel</button>
                <a href="fileDownload?filename=product_template.xlsx" class="btn" style="background: #ff9800; color: white;">下载模板</a>
                <span style="font-size: 0.85em; color: #555;">(支持 .xlsx/.xls 格式)</span>
                <a href="${pageContext.request.contextPath}/productAdd.jsp" class="btn" style="background: #4caf50; color: white;">添加产品</a>
            </form>
        </div>
    </c:if>

    <div style="margin: 15px 0;">
        <span style="color: #666;">产品库共计 <strong>${list.size()}</strong> 条记录</span>
    </div>

    <table border="1" cellpadding="8" cellspacing="0" width="100%">
        <tr style="background: #e3f2fd;">
            <th>产品图片</th>
            <th>产品名</th>
            <th>规格</th>
            <th>预测单价</th>
            <c:if test="${loginRole == 'staff'}">
                <th>最新成交价</th>
            </c:if>
            <th>操作</th>
        </tr>
        <c:forEach var="p" items="${list}">
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${p.pname.contains('六角螺栓')}">
                            <img src="photo/六角螺栓.jpg" alt="${p.pname}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;">
                        </c:when>
                        <c:when test="${p.pname.contains('内六角扳手')}">
                            <img src="photo/内六角扳手.jpg" alt="${p.pname}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;">
                        </c:when>
                        <c:when test="${p.pname.contains('平垫圈')}">
                            <img src="photo/平垫圈.jpg" alt="${p.pname}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;">
                        </c:when>
                        <c:when test="${p.pname.contains('膨胀螺栓')}">
                            <img src="photo/膨胀螺栓.jpg" alt="${p.pname}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;">
                        </c:when>
                        <c:when test="${p.pname.contains('自攻螺丝')}">
                            <img src="photo/自攻螺丝.jpg" alt="${p.pname}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;">
                        </c:when>
                        <c:when test="${p.pname.contains('重型合页')}">
                            <img src="photo/重型合页.jpg" alt="${p.pname}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;">
                        </c:when>
                        <c:otherwise>
                            <img src="photo/one.jpg" alt="${p.pname}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;">
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${p.pname}</td>
                <td>${p.specs}</td>
                <td>¥${p.price}</td>
                <c:if test="${loginRole == 'staff'}">
                    <td>
                        <c:choose>
                            <c:when test="${p.latest_quote > 0}">
                                <span style="color: #dc2626; font-weight: bold;">¥${p.latest_quote}</span>
                            </c:when>
                            <c:otherwise>
                                <span style="color: #999; font-style: italic;">暂无报价</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </c:if>
                <td>
                    <a href="productDetail?id=${p.id}" class="btn-small">详情</a>
                    <c:if test="${loginRole == 'staff'}">
                        <a href="productHistory?productName=${p.pname}" class="btn-small" style="background: #2196f3; color: white;">历史分析</a>
                        <a href="productEdit?id=${p.id}" class="btn-small" style="background: #ff9800; color: white;">编辑</a>
                        <a href="productDelete?id=${p.id}" onclick="return confirm('确定删除该产品？')" class="btn-small btn-danger">删除</a>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty list || list.size() == 0}">
            <tr>
                <td colspan="${loginRole == 'staff' ? '6' : '5'}" style="text-align: center; padding: 40px; color: #999;">
                    暂无产品数据
                </td>
            </tr>
        </c:if>
    </table>
</div>
</body>
</html>