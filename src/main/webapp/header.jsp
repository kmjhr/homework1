<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> <!-- JSTL标签库 -->
<div style="text-align: right; padding: 10px;">
  <%-- 监听器应用：显示在线用户数和网站访问量 --%>
  <span style="color: #666; font-size: 12px; margin-right: 15px;">
    在线用户：${applicationScope.onlineUserCount > 0 ? applicationScope.onlineUserCount : 0} 人
  </span>
  <span style="color: #666; font-size: 12px; margin-right: 15px;">
    访问量：${applicationScope.totalVisitCount > 0 ? applicationScope.totalVisitCount : 0}
  </span>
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
    </c:when>
    <%-- 普通用户/未登录：显示「询价中心」，指向userCenter --%>
    <c:otherwise>
      <a href="${pageContext.request.contextPath}/userCenter">询价中心</a>
    </c:otherwise>
  </c:choose>

  <a href="${pageContext.request.contextPath}/about.jsp">关于我们</a>

</nav>