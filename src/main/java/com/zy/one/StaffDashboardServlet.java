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

@WebServlet("/staffDashboard")
public class StaffDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        String role = (String) session.getAttribute("loginRole");
        if (!"staff".equals(role)) {
            resp.sendRedirect("login1.jsp");
            return;
        }

        try (Connection conn = DBUtil.getConnection()) {
            // 1. 待处理询价数
            String pendingSql = "SELECT COUNT(*) FROM inquiry_batch WHERE status='待审核' OR status='待报价'";
            try (PreparedStatement pstmt = conn.prepareStatement(pendingSql);
                 ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) req.setAttribute("pendingCount", rs.getInt(1));
            }

            // 2. 今日新增询价
            String todaySql = "SELECT COUNT(*) FROM inquiry_batch WHERE DATE(create_time) = CURDATE()";
            try (PreparedStatement pstmt = conn.prepareStatement(todaySql);
                 ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) req.setAttribute("todayCount", rs.getInt(1));
            }

            // 3. 本月最高报价产品
            String maxPriceSql = "SELECT product_name, MAX(unit_price) FROM inquiry_item " +
                                "JOIN inquiry_batch ON inquiry_item.batch_no = inquiry_batch.batch_no " +
                                "WHERE MONTH(inquiry_batch.create_time) = MONTH(CURDATE()) " +
                                "GROUP BY product_name ORDER BY MAX(unit_price) DESC LIMIT 1";
            try (PreparedStatement pstmt = conn.prepareStatement(maxPriceSql);
                 ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    req.setAttribute("maxPriceProduct", rs.getString(1));
                    req.setAttribute("maxPriceValue", rs.getDouble(2));
                }
            }

            // 4. 总产品数
            String productCountSql = "SELECT COUNT(*) FROM product";
            try (PreparedStatement pstmt = conn.prepareStatement(productCountSql);
                 ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) req.setAttribute("productCount", rs.getInt(1));
            }

            req.getRequestDispatcher("staffCenter.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("error.jsp");
        }
    }
}
