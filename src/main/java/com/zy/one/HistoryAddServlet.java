package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Date;
import java.util.UUID;

@WebServlet("/historyAdd")
public class HistoryAddServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            String role = (String) req.getSession().getAttribute("loginRole");
            if (role == null || !role.equals("staff")) {
                resp.sendRedirect("login1.jsp");
                return;
            }

            String batchNo = req.getParameter("batchNo");
            String username = req.getParameter("username");
            String staffRemark = req.getParameter("staffRemark");
            String totalPriceStr = req.getParameter("totalPrice");
            String isFavoriteStr = req.getParameter("isFavorite");

            if (batchNo == null || username == null || totalPriceStr == null) {
                resp.getWriter().write("<script>alert('请填写必要信息！');history.back();</script>");
                return;
            }

            Connection conn = DBUtil.getConnection();

            // 检查批次号是否已存在
            String checkSql = "SELECT COUNT(*) FROM inquiry_batch WHERE batch_no=?";
            try (PreparedStatement pstmt = conn.prepareStatement(checkSql)) {
                pstmt.setString(1, batchNo);
                ResultSet rs = pstmt.executeQuery();
                if (rs.next() && rs.getInt(1) > 0) {
                    resp.getWriter().write("<script>alert('批次号已存在！');history.back();</script>");
                    return;
                }
            }

            double totalPrice = Double.parseDouble(totalPriceStr);
            int isFavorite = "1".equals(isFavoriteStr) ? 1 : 0;

            // 插入批次信息
            String batchSql = "INSERT INTO inquiry_batch (batch_no, username, total_quantity, total_price, staff_price, staff_remark, handle_status, status, is_favorite, is_history, create_time, update_time, source) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            try (PreparedStatement pstmt = conn.prepareStatement(batchSql)) {
                pstmt.setString(1, batchNo);
                pstmt.setString(2, username);
                pstmt.setInt(3, 0); // 总数量，后续计算
                pstmt.setDouble(4, totalPrice);
                pstmt.setDouble(5, totalPrice);
                pstmt.setString(6, staffRemark);
                pstmt.setString(7, "已报价");
                pstmt.setString(8, "已报价");
                pstmt.setInt(9, isFavorite);
                pstmt.setInt(10, 1); // 标记为历史记录
                pstmt.setTimestamp(11, new java.sql.Timestamp(new Date().getTime()));
                pstmt.setTimestamp(12, new java.sql.Timestamp(new Date().getTime()));
                pstmt.setString(13, "手动添加");
                pstmt.executeUpdate();
            }

            // 处理产品明细
            String[] productNames = req.getParameterValues("productName");
            String[] quantities = req.getParameterValues("quantity");
            String[] unitPrices = req.getParameterValues("unitPrice");

            int totalQuantity = 0;
            if (productNames != null && quantities != null && unitPrices != null) {
                for (int i = 0; i < productNames.length; i++) {
                    String productName = productNames[i];
                    int quantity = Integer.parseInt(quantities[i]);
                    double unitPrice = Double.parseDouble(unitPrices[i]);
                    double itemTotalPrice = quantity * unitPrice;

                    totalQuantity += quantity;

                    // 插入产品明细
                    String itemSql = "INSERT INTO inquiry_item (id, batch_no, product_name, quantity, unit_price, total_price, is_history, create_time) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
                    try (PreparedStatement pstmt = conn.prepareStatement(itemSql)) {
                        pstmt.setString(1, UUID.randomUUID().toString());
                        pstmt.setString(2, batchNo);
                        pstmt.setString(3, productName);
                        pstmt.setInt(4, quantity);
                        pstmt.setDouble(5, unitPrice);
                        pstmt.setDouble(6, itemTotalPrice);
                        pstmt.setInt(7, 1); // 标记为历史记录
                        pstmt.setTimestamp(8, new java.sql.Timestamp(new Date().getTime()));
                        pstmt.executeUpdate();
                    }
                }

                // 更新总数量
                String updateSql = "UPDATE inquiry_batch SET total_quantity=? WHERE batch_no=?";
                try (PreparedStatement pstmt = conn.prepareStatement(updateSql)) {
                    pstmt.setInt(1, totalQuantity);
                    pstmt.setString(2, batchNo);
                    pstmt.executeUpdate();
                }
            }

            resp.getWriter().write("<script>alert('添加成功！');location.href='historyInquiryList'</script>");

        } catch (Exception e) {
            e.printStackTrace();
            try {
                resp.getWriter().write("<script>alert('添加失败：" + e.getMessage() + "');history.back();</script>");
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}