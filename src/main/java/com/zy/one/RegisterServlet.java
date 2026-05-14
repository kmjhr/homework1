package com.zy.one;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String company = request.getParameter("company");

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement("INSERT INTO user(username,password,company,role) VALUES(?,?,?,'user')")) {

            pstmt.setString(1, username);
            pstmt.setString(2, password);
            pstmt.setString(3, company);
            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                response.sendRedirect(request.getContextPath() + "/login1.jsp");
            } else {
                response.getWriter().write("注册失败");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("服务器异常：" + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}