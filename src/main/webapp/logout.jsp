<%@ page import="jakarta.servlet.http.Cookie" %>
<%
    // 清除session
    session.invalidate();
    // 清除cookie
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("loginUser".equals(cookie.getName())) {
                cookie.setMaxAge(0);
                cookie.setPath(request.getContextPath());
                response.addCookie(cookie);
                break;
            }
        }
    }
    response.sendRedirect("index1.jsp");
%>