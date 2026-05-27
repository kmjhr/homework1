package com.zy.one;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String company = request.getParameter("company");

        if (username == null || username.trim().isEmpty() ||
                password == null || password.trim().isEmpty() ||
                company == null || company.trim().isEmpty()) {
            response.getWriter().write("所有字段不能为空！");
            return;
        }

        try (Connection conn = DBUtil.getConnection()) {
            // 先检查用户名是否已存在
            String checkSql = "SELECT COUNT(*) FROM user WHERE username = ?";
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setString(1, username.trim());
            ResultSet rs = checkStmt.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                response.getWriter().write("用户名已被注册，请返回重新填写");
                return;
            }

            // 再执行插入
            String insertSql = "INSERT INTO user(username, password, company, role) VALUES (?, ?, ?, 'user')";
            PreparedStatement pstmt = conn.prepareStatement(insertSql);
            pstmt.setString(1, username.trim());
            pstmt.setString(2, MD5Util.encode(password));
            pstmt.setString(3, company.trim());

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                response.sendRedirect(request.getContextPath() + "/login1.jsp");
            } else {
                response.getWriter().write("注册失败，请重试");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("服务器异常：" + e.getMessage());
        }
    }

}