package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/historyInquiryDetail")
public class HistoryInquiryDetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            String role = (String) req.getSession().getAttribute("loginRole");
            if (role == null || !role.equals("staff")) {
                resp.sendRedirect("login1.jsp");
                return;
            }

            String batchNo = req.getParameter("batchNo");
            Connection conn = DBUtil.getConnection();

            Map<String, Object> batch = new HashMap<>();
            String batchSql = "SELECT * FROM inquiry_batch WHERE batch_no=?";
            try (PreparedStatement pstmt = conn.prepareStatement(batchSql)) {
                pstmt.setString(1, batchNo);
                ResultSet rs = pstmt.executeQuery();
                if (rs.next()) {
                    batch.put("batch_no", rs.getString("batch_no"));
                    batch.put("username", rs.getString("username"));
                    batch.put("total_quantity", rs.getInt("total_quantity"));
                    batch.put("total_price", rs.getDouble("total_price"));
                    batch.put("status", rs.getString("status"));
                    batch.put("user_remark", rs.getString("user_remark"));
                    batch.put("staff_price", rs.getDouble("staff_price"));
                    batch.put("staff_remark", rs.getString("staff_remark"));
                    batch.put("handle_status", rs.getString("handle_status"));
                    batch.put("file_path", rs.getString("file_path"));
                    batch.put("isFavorite", rs.getInt("is_favorite"));
                }
            }

            ArrayList<Map<String, Object>> items = new ArrayList<>();
            String itemSql = "SELECT * FROM inquiry_item WHERE batch_no=?";
            try (PreparedStatement pstmt = conn.prepareStatement(itemSql)) {
                pstmt.setString(1, batchNo);
                ResultSet rs = pstmt.executeQuery();
                while (rs.next()) {
                    Map<String, Object> item = new HashMap<>();
                    String productName = rs.getString("product_name");
                    item.put("product_name", productName);
                    item.put("quantity", rs.getInt("quantity"));
                    item.put("unit_price", rs.getDouble("unit_price"));
                    item.put("total_price", rs.getDouble("total_price"));

                    String historySql = "SELECT MAX(unit_price) as max_p, MIN(unit_price) as min_p, AVG(unit_price) as avg_p FROM inquiry_item WHERE product_name=? AND batch_no != ?";
                    try (PreparedStatement hpstmt = conn.prepareStatement(historySql)) {
                        hpstmt.setString(1, productName);
                        hpstmt.setString(2, batchNo);
                        ResultSet hrs = hpstmt.executeQuery();
                        if (hrs.next()) {
                            item.put("history_max", hrs.getDouble("max_p"));
                            item.put("history_min", hrs.getDouble("min_p"));
                            item.put("history_avg", hrs.getDouble("avg_p"));
                        }
                        hrs.close();
                    }
                    items.add(item);
                }
            }

            req.setAttribute("batch", batch);
            req.setAttribute("items", items);
            req.getRequestDispatcher("/historyInquiryDetail.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            String action = req.getParameter("action");
            String batchNo = req.getParameter("batchNo");

            Connection conn = DBUtil.getConnection();

            if ("update".equals(action)) {
                String staffPrice = req.getParameter("staff_price");
                String staffRemark = req.getParameter("staff_remark");

                String sql = "UPDATE inquiry_batch SET staff_price=?, staff_remark=? WHERE batch_no=?";
                try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                    pstmt.setDouble(1, Double.parseDouble(staffPrice));
                    pstmt.setString(2, staffRemark);
                    pstmt.setString(3, batchNo);
                    pstmt.executeUpdate();
                }
                resp.getWriter().write("<script>alert('修改成功！');location.href='historyInquiryDetail?batchNo=" + batchNo + "'</script>");

            } else if ("delete".equals(action)) {
                String deleteItemSql = "DELETE FROM inquiry_item WHERE batch_no=?";
                try (PreparedStatement pstmt = conn.prepareStatement(deleteItemSql)) {
                    pstmt.setString(1, batchNo);
                    pstmt.executeUpdate();
                }

                String deleteBatchSql = "DELETE FROM inquiry_batch WHERE batch_no=?";
                try (PreparedStatement pstmt = conn.prepareStatement(deleteBatchSql)) {
                    pstmt.setString(1, batchNo);
                    pstmt.executeUpdate();
                }
                resp.getWriter().write("<script>alert('删除成功！');location.href='historyInquiryList'</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            try {
                resp.getWriter().write("<script>alert('操作失败：" + e.getMessage() + "');history.back();</script>");
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}