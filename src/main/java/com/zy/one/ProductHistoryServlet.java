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
import java.util.List;
import java.util.Map;

@WebServlet("/productHistory")
public class ProductHistoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            String productName = req.getParameter("productName");
            if (productName == null || productName.isEmpty()) {
                resp.getWriter().write("未指定产品名称");
                return;
            }

            Connection conn = DBUtil.getConnection();
            // 查询该产品在所有【已审核/历史】询价单中的表现
            String sql = "SELECT i.unit_price, i.quantity, b.username, b.create_time, b.batch_no, u.company " +
                         "FROM inquiry_item i " +
                         "JOIN inquiry_batch b ON i.batch_no = b.batch_no " +
                         "LEFT JOIN user u ON b.username = u.username " +
                         "WHERE i.product_name = ? " +
                         "ORDER BY b.create_time DESC";

            List<Map<String, Object>> history = new ArrayList<>();
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, productName);
                ResultSet rs = pstmt.executeQuery();
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("unit_price", rs.getDouble("unit_price"));
                    row.put("quantity", rs.getInt("quantity"));
                    row.put("username", rs.getString("username"));
                    row.put("company", rs.getString("company"));
                    row.put("create_time", rs.getString("create_time"));
                    row.put("batch_no", rs.getString("batch_no"));
                    history.add(row);
                }
            }

            req.setAttribute("productName", productName);
            req.setAttribute("history", history);

            // 计算统计数据
            if (!history.isEmpty()) {
                double maxPrice = history.stream().mapToDouble(m -> (double) m.get("unit_price")).max().orElse(0);
                double minPrice = history.stream().mapToDouble(m -> (double) m.get("unit_price")).min().orElse(0);
                double avgPrice = history.stream().mapToDouble(m -> (double) m.get("unit_price")).average().orElse(0);
                int totalQuantity = history.stream().mapToInt(m -> (int) m.get("quantity")).sum();

                req.setAttribute("maxPrice", maxPrice);
                req.setAttribute("minPrice", minPrice);
                req.setAttribute("avgPrice", avgPrice);
                req.setAttribute("totalQuantity", totalQuantity);
            }

            req.getRequestDispatcher("/productHistory.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
