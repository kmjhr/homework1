package com.zy.one;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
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
            pstmt.setString(2, password);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                // 登录成功：存Session+跳转
                String role = rs.getString("role");
                HttpSession session = request.getSession();
                session.setAttribute("loginUser", username);
                session.setAttribute("loginRole", role);

                if ("staff".equals(role)) {
                    response.sendRedirect(request.getContextPath() + "/index1.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/index1.jsp");
                }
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