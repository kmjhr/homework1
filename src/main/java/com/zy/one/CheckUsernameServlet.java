package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/checkUsername")
public class CheckUsernameServlet extends HttpServlet {

    // 只实现 doGet，不调用任何其他方法，避免重定向
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        // 1. 强制设置编码和响应类型，避免乱码和重定向
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setStatus(HttpServletResponse.SC_OK); // 强制 200 状态码，不重定向

        PrintWriter out = resp.getWriter();
        String username = req.getParameter("username");

        // 2. 判空校验
        if (username == null || username.trim().isEmpty()) {
            out.print("{\"available\":false,\"message\":\"用户名不能为空\"}");
            return;
        }

        try {
            // 3. 数据库查询（表名一定是 user）
            Connection conn = DBUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM user WHERE username = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username.trim());
            ResultSet rs = pstmt.executeQuery();

            boolean available = true;
            String message = "用户名可用";

            if (rs.next() && rs.getInt(1) > 0) {
                available = false;
                message = "用户名已被注册";
            }

            // 4. 直接返回 JSON，不做任何跳转
            out.print("{\"available\":" + available + ",\"message\":\"" + message + "\"}");

            // 5. 关闭资源
            rs.close();
            pstmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            // 异常时也返回合法 JSON，不重定向
            out.print("{\"available\":false,\"message\":\"检查失败：" + e.getMessage().replace("\"", "\\\"") + "\"}");
        }
    }

    // 禁用 doPost，避免误调用
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setStatus(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
        resp.getWriter().print("{\"available\":false,\"message\":\"不支持POST请求\"}");
    }
}