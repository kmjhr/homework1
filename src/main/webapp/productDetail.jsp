<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head><title>产品详情</title><link rel="stylesheet" href="css/common.css"></head>
<body>
<%@ include file="header.jsp" %>
<div style="width:800px;margin:0 auto;">
  <h2>${product.pname}</h2>
  <div style="display: flex; gap: 20px;">
    <div style="flex: 1;">
      <c:choose>
        <c:when test="${product.pname.contains('六角螺栓')}">
          <img src="photo/六角螺栓.jpg" alt="${product.pname}" style="max-width: 100%; border: 1px solid #ddd;">
        </c:when>
        <c:when test="${product.pname.contains('内六角扳手')}">
          <img src="photo/内六角扳手.jpg" alt="${product.pname}" style="max-width: 100%; border: 1px solid #ddd;">
        </c:when>
        <c:when test="${product.pname.contains('平垫圈')}">
          <img src="photo/平垫圈.jpg" alt="${product.pname}" style="max-width: 100%; border: 1px solid #ddd;">
        </c:when>
        <c:when test="${product.pname.contains('膨胀螺栓')}">
          <img src="photo/膨胀螺栓.jpg" alt="${product.pname}" style="max-width: 100%; border: 1px solid #ddd;">
        </c:when>
        <c:when test="${product.pname.contains('自攻螺丝')}">
          <img src="photo/自攻螺丝.jpg" alt="${product.pname}" style="max-width: 100%; border: 1px solid #ddd;">
        </c:when>
        <c:when test="${product.pname.contains('重型合页')}">
          <img src="photo/重型合页.jpg" alt="${product.pname}" style="max-width: 100%; border: 1px solid #ddd;">
        </c:when>
        <c:otherwise>
          <img src="photo/one.jpg" alt="${product.pname}" style="max-width: 100%; border: 1px solid #ddd;">
        </c:otherwise>
      </c:choose>
    </div>
    <div style="flex: 1;">
      <p><strong>预测单价：</strong> <span style="color: #666;">${product.price} 元</span></p>
      <c:if test="${loginRole == 'staff'}">
          <p><strong>最新成交价：</strong> 
            <c:choose>
                <c:when test="${product.latest_quote > 0}">
                    <strong style="color: #e91e63; font-size: 1.2em;">${product.latest_quote} 元</strong>
                </c:when>
                <c:otherwise>
                    <span style="color: #999;">暂无成交记录</span>
                </c:otherwise>
            </c:choose>
          </p>
      </c:if>
      <p><strong>规格：</strong> ${product.specs}</p>
      <p><strong>介绍：</strong></p>
      <div style="background: #f9f9f9; padding: 10px; border-radius: 4px;">
        ${product.intro}
      </div>
      <br>
      <c:choose>
        <c:when test="${product.pname.contains('六角螺栓')}">
          <a href="photo/六角螺栓.jpg" download class="btn">下载产品图片</a>
        </c:when>
        <c:when test="${product.pname.contains('内六角扳手')}">
          <a href="photo/内六角扳手.jpg" download class="btn">下载产品图片</a>
        </c:when>
        <c:when test="${product.pname.contains('平垫圈')}">
          <a href="photo/平垫圈.jpg" download class="btn">下载产品图片</a>
        </c:when>
        <c:when test="${product.pname.contains('膨胀螺栓')}">
          <a href="photo/膨胀螺栓.jpg" download class="btn">下载产品图片</a>
        </c:when>
        <c:when test="${product.pname.contains('自攻螺丝')}">
          <a href="photo/自攻螺丝.jpg" download class="btn">下载产品图片</a>
        </c:when>
        <c:when test="${product.pname.contains('重型合页')}">
          <a href="photo/重型合页.jpg" download class="btn">下载产品图片</a>
        </c:when>
        <c:otherwise>
          <a href="photo/one.jpg" download class="btn">下载产品图片</a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
  <br>
  <a href="productList">返回列表</a>
</div>
</body>
</html>