<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.zy.one.NewsCrawler" %>

<html>
<head>
    <title>首页</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>

<%@ include file="header.jsp" %>

<h2>最新新闻</h2>

<ul>
    <%
        List<NewsCrawler.News> list =
                (List<NewsCrawler.News>) request.getAttribute("newsList");

        if (list != null) {
            for (NewsCrawler.News news : list) {
    %>
    <li>
        <a href="<%=news.getLink()%>" target="_blank">
            <%=news.getTitle()%>
        </a>
    </li>
    <%
            }
        }
    %>
</ul>


<%@ include file="footer.jsp" %>
</body>
</html>