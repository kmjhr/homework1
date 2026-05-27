package com.zy.one;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Cookie;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 强制设置编码，杜绝乱码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 2. 获取参数并校验非空
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // ====== 新增代码1：保留用户名到request（输错后不清空） ======
        request.setAttribute("username", username);

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            // 参数为空：把提示存到request，转发回登录页
            request.setAttribute("msg", "请输入用户名和密码！");
            request.getRequestDispatcher("/login1.jsp").forward(request, response);
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // 3. 数据库连接（不用try-with-resources，手动关闭更可控）
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM user WHERE username=? AND password=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, MD5Util.encode(password));
            rs = pstmt.executeQuery();

            if (rs.next()) {
                // 登录成功：先销毁旧Session防止Session固定攻击，再创建新Session
                HttpSession oldSession = request.getSession(false);
                if (oldSession != null) {
                    oldSession.invalidate();
                }
                
                String role = rs.getString("role");
                String company = rs.getString("company"); // 获取公司字段
                HttpSession session = request.getSession(true); // 创建新Session
                session.setAttribute("loginUser", username);
                session.setAttribute("loginRole", role);
                session.setAttribute("loginCompany", company); // 存入 Session

                // 检查是否勾选了"记住我"
                String remember = request.getParameter("remember");
                if ("on".equals(remember)) {
                    // 创建Cookie，设置最大存活时间为7天
                    Cookie cookie = new Cookie("loginUser", username);
                    cookie.setMaxAge(7 * 24 * 60 * 60); // 7天
                    cookie.setPath(request.getContextPath()); // 设置路径为应用根路径
                    cookie.setHttpOnly(true); // 防止JavaScript访问，增强安全性
                    cookie.setSecure(request.isSecure()); // 仅在HTTPS连接时发送Cookie
                    response.addCookie(cookie); // 发送到客户端
                }

                // 统一重定向到news页面
                response.sendRedirect(request.getContextPath() + "/news");
            } else {
                // 登录失败：把提示存到request，转发回登录页（核心改法）
                // ====== 新增代码2：兜底防空，确保msg一定有值 ======
                String errorMsg = "账号或密码错误，请重新输入！";
                request.setAttribute("msg", errorMsg);
                request.getRequestDispatcher("/login1.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            // 异常提示
            request.setAttribute("msg", "服务器异常：" + e.getMessage());
            request.getRequestDispatcher("/login1.jsp").forward(request, response);
        } finally {
            // 4. 手动关闭所有资源，避免响应流占用
            DBUtil.close(conn, pstmt, rs);
        }
    }

    // GET请求直接转发到登录页，防止空白
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/login1.jsp").forward(request, response);
    }
}