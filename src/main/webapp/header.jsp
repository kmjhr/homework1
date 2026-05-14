<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> <!-- 新增JSTL标签库 -->
<div style="text-align: right; padding: 10px;">
  <%
    String loginUser = (String) session.getAttribute("loginUser");
    String loginCompany = (String) session.getAttribute("loginCompany");
    if (loginUser != null) {
  %>
  欢迎你，<%= loginUser %> <%= (loginCompany != null && !loginCompany.isEmpty()) ? "[" + loginCompany + "]" : "" %> | <a href="logout.jsp">退出登录</a>
  <% } else { %>
  <a href="login1.jsp">登录</a> | <a href="register.jsp">注册</a>
  <% } %>
</div>
<header>
  <h2>贸易管理系统</h2>
</header>
<nav>
  <a href="${pageContext.request.contextPath}/news">首页</a>
  <a href="${pageContext.request.contextPath}/productList">产品中心</a>

  <%-- 核心：判断角色，动态显示导航 --%>
  <c:choose>
    <%-- 员工角色：显示「询价处理」 --%>
    <c:when test="${sessionScope.loginRole == 'staff'}">
      <a href="${pageContext.request.contextPath}/staffInquiryList">询价处理</a>
      <a href="${pageContext.request.contextPath}/historyInquiryList">历史报价库</a>
      <a href="${pageContext.request.contextPath}/favoriteInquiryList" >收藏报价库</a>
    </c:when>
    <%-- 普通用户/未登录：显示「询价中心」，指向userCenter --%>
    <c:otherwise>
      <a href="${pageContext.request.contextPath}/userCenter">询价中心</a>
    </c:otherwise>
  </c:choose>

  <a href="${pageContext.request.contextPath}/about.jsp">关于我们</a>

</nav>