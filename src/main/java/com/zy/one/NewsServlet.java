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

@WebServlet("/news")
public class NewsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            List<NewsCrawler.News> newsList = NewsCrawler.fetchNews();
            req.setAttribute("newsList", newsList);

            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            try {
                conn = DBUtil.getConnection();
                // 通过JOIN查询计算每个产品的销量，按销量排序
                String sql = "SELECT p.*, COALESCE(SUM(ii.quantity), 0) as sales " +
                            "FROM product p " +
                            "LEFT JOIN inquiry_item ii ON p.pname = ii.product_name " +
                            "GROUP BY p.id " +
                            "ORDER BY sales DESC " +
                            "LIMIT 8";
                pstmt = conn.prepareStatement(sql);
                rs = pstmt.executeQuery();

                ArrayList<Map<String, Object>> productList = new ArrayList<>();
                while (rs.next()) {
                    Map<String, Object> map = new HashMap<>();
                    map.put("id", rs.getInt("id"));
                    map.put("pname", rs.getString("pname"));
                    map.put("price", rs.getDouble("price"));
                    map.put("intro", rs.getString("intro"));
                    map.put("specs", rs.getString("spec"));
                    map.put("img_path", rs.getString("img_path"));
                    map.put("sales", rs.getInt("sales"));
                    productList.add(map);
                }
                req.setAttribute("productList", productList);
                System.out.println("产品数量: " + productList.size());
            } catch (Exception e) {
                e.printStackTrace();
                System.out.println("数据库查询错误: " + e.getMessage());
                // 出错时使用备用查询
                try {
                    String backupSql = "SELECT * FROM product ORDER BY id DESC LIMIT 8";
                    pstmt = conn.prepareStatement(backupSql);
                    rs = pstmt.executeQuery();
                    ArrayList<Map<String, Object>> productList = new ArrayList<>();
                    while (rs.next()) {
                        Map<String, Object> map = new HashMap<>();
                        map.put("id", rs.getInt("id"));
                        map.put("pname", rs.getString("pname"));
                        map.put("price", rs.getDouble("price"));
                        map.put("intro", rs.getString("intro"));
                        map.put("specs", rs.getString("spec"));
                        map.put("img_path", rs.getString("img_path"));
                        map.put("sales", 0);
                        productList.add(map);
                    }
                    req.setAttribute("productList", productList);
                    System.out.println("使用备用查询，产品数量: " + productList.size());
                } catch (Exception backupEx) {
                    backupEx.printStackTrace();
                }
            } finally {
                DBUtil.close(conn, pstmt, rs);
            }

            req.getRequestDispatcher("/news.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}