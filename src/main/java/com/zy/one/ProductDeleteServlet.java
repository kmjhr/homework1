package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/productDelete")
public class ProductDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            HttpSession session = req.getSession();
            String role = (String) session.getAttribute("loginRole");
            if (role == null || !role.equals("staff")) {
                resp.getWriter().write("无权限");
                return;
            }

            int id = Integer.parseInt(req.getParameter("id"));
            Connection conn = DBUtil.getConnection();
            PreparedStatement pstmt = conn.prepareStatement("DELETE FROM product WHERE id=?");
            pstmt.setInt(1, id);
            pstmt.executeUpdate();

            resp.sendRedirect("productList");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}