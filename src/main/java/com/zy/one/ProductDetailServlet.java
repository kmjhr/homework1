package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/productDetail")
public class ProductDetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            Connection conn = DBUtil.getConnection();
            // 关联查询最新成交价
            String sql = "SELECT p.*, " +
                         "(SELECT ii.unit_price FROM inquiry_item ii " +
                         " JOIN inquiry_batch ib ON ii.batch_no = ib.batch_no " +
                         " WHERE ii.product_name = p.pname AND ib.status = '已报价' " +
                         " ORDER BY ib.create_time DESC LIMIT 1) as latest_quote " +
                         "FROM product p WHERE p.id=?";
            
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("id", rs.getInt("id"));
                map.put("pname", rs.getString("pname"));
                map.put("price", rs.getDouble("price"));
                map.put("intro", rs.getString("intro"));
                map.put("specs", rs.getString("spec")); // 对应数据库 spec
                map.put("photo", rs.getString("img_path")); // 对应数据库 img_path
                map.put("latest_quote", rs.getDouble("latest_quote")); // 最新成交价
                req.setAttribute("product", map);
            }
            req.getRequestDispatcher("/productDetail.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}