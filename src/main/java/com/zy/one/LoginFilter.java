package com.zy.one;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Cookie;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebFilter(urlPatterns = {"/*"})
public class LoginFilter implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) throws ServletException, IOException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) resp;

        // 首先检查是否已登录
        Object user = request.getSession().getAttribute("loginUser");
        if (user == null) {
            // 检查cookie中是否有登录信息（所有请求都检查）
            Cookie[] cookies = request.getCookies();
            if (cookies != null) {
                for (Cookie cookie : cookies) {
                    if ("loginUser".equals(cookie.getName())) {
                        String username = cookie.getValue();
                        // 根据用户名从数据库中获取用户信息
                        Connection conn = null;
                        PreparedStatement pstmt = null;
                        ResultSet rs = null;
                        try {
                            conn = DBUtil.getConnection();
                            String sql = "SELECT * FROM user WHERE username=?";
                            pstmt = conn.prepareStatement(sql);
                            pstmt.setString(1, username);
                            rs = pstmt.executeQuery();
                            if (rs.next()) {
                                // 自动登录成功，创建session
                                String role = rs.getString("role");
                                String company = rs.getString("company");
                                HttpSession session = request.getSession();
                                session.setAttribute("loginUser", username);
                                session.setAttribute("loginRole", role);
                                session.setAttribute("loginCompany", company);
                                break; // 自动登录成功后跳出循环
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            DBUtil.close(conn, pstmt, rs);
                        }
                    }
                }
            }
        }

        // 排除不需要登录的路径
        String path = request.getServletPath();
        if (path.equals("/login1.jsp") || path.equals("/RegisterServlet") || path.equals("/LoginServlet") || path.equals("/register.jsp")
                || path.equals("/checkUsername") ||path.equals("/news") || path.equals("/productList") || path.equals("/productDetail") || path.equals("/about.jsp") ||
            path.equals("/index1.jsp") || path.equals("/error.jsp") || path.equals("/fileDownload") ||
            path.startsWith("/css/") || path.startsWith("/photo/")) {
            chain.doFilter(req, resp);
            return;
        }

        // 检查是否已登录（包括自动登录后的情况）
        user = request.getSession().getAttribute("loginUser");
        if (user == null) {
            // 没有登录信息，跳转到登录页
            response.sendRedirect("login1.jsp");
            return;
        }
        chain.doFilter(req, resp);
    }
}