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

            // 增强查询：关联查询每个产品的“最新成交单价”
            StringBuilder sql = new StringBuilder(
                "SELECT p.*, " +
                "(SELECT ii.unit_price FROM inquiry_item ii " +
                " JOIN inquiry_batch ib ON ii.batch_no = ib.batch_no " +
                " WHERE ii.product_name = p.pname AND ib.status = '已报价' " +
                " ORDER BY ib.create_time DESC LIMIT 1) as latest_quote " +
                "FROM product p WHERE 1=1"
            );
            ArrayList<Object> params = new ArrayList<>();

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
                map.put("specs", rs.getString("spec")); // 对应数据库 spec
                map.put("latest_quote", rs.getDouble("latest_quote")); // 最新成交价
                list.add(map);
            }
            req.setAttribute("list", list);
            req.setAttribute("keyword", keyword);
            req.setAttribute("minPrice", minPrice);
            req.setAttribute("maxPrice", maxPrice);
            req.getRequestDispatcher("/productList.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}