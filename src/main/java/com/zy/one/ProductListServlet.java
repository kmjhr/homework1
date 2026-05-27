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

@WebServlet("/productList")
public class ProductListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            String keyword = req.getParameter("keyword");
            String minPrice = req.getParameter("minPrice");
            String maxPrice = req.getParameter("maxPrice");
            String category = req.getParameter("category");

            StringBuilder sql = new StringBuilder(
                "SELECT p.*, " +
                "(SELECT ii.unit_price FROM inquiry_item ii " +
                " JOIN inquiry_batch ib ON ii.batch_no = ib.batch_no " +
                " WHERE ii.product_name = p.pname AND ib.status = '已报价' " +
                " ORDER BY ib.create_time DESC LIMIT 1) as latest_quote " +
                "FROM product p WHERE 1=1"
            );
            ArrayList<Object> params = new ArrayList<>();

            if (category != null && !category.trim().isEmpty() && !"all".equals(category)) {
                switch (category) {
                    case "bolt":
                        sql.append(" AND (pname LIKE ? OR pname LIKE ? OR pname LIKE ?)");
                        params.add("%螺栓%");
                        params.add("%螺丝%");
                        params.add("%螺钉%");
                        break;
                    case "nut":
                        sql.append(" AND pname LIKE ?");
                        params.add("%螺母%");
                        break;
                    case "washer":
                        sql.append(" AND pname LIKE ?");
                        params.add("%垫圈%");
                        break;
                    case "tool":
                        sql.append(" AND (pname LIKE ? OR pname LIKE ? OR pname LIKE ?)");
                        params.add("%扳手%");
                        params.add("%工具%");
                        params.add("%钳子%");
                        break;
                }
            }

            if (keyword != null && !keyword.trim().isEmpty()) {
                sql.append(" AND pname LIKE ?");
                params.add("%" + keyword.trim() + "%");
            }
            if (minPrice != null && !minPrice.trim().isEmpty()) {
                sql.append(" AND price >= ?");
                params.add(Double.parseDouble(minPrice));
            }
            if (maxPrice != null && !maxPrice.trim().isEmpty()) {
                sql.append(" AND price <= ?");
                params.add(Double.parseDouble(maxPrice));
            }

            sql.append(" ORDER BY id DESC");

            Connection conn = DBUtil.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql.toString());
            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }
            ResultSet rs = pstmt.executeQuery();
            ArrayList<Map<String, Object>> list = new ArrayList<>();

            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("id", rs.getInt("id"));
                map.put("pname", rs.getString("pname"));
                map.put("price", rs.getDouble("price"));
                map.put("intro", rs.getString("intro"));
                map.put("specs", rs.getString("spec"));
                map.put("latest_quote", rs.getDouble("latest_quote"));
                list.add(map);
            }
            rs.close();
            pstmt.close();
            conn.close();

            req.setAttribute("list", list);
            req.setAttribute("keyword", keyword);
            req.setAttribute("minPrice", minPrice);
            req.setAttribute("maxPrice", maxPrice);
            req.setAttribute("category", category);
            req.getRequestDispatcher("/productList.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
