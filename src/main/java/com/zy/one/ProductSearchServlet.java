package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/productSearch")
public class ProductSearchServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String keyword = request.getParameter("keyword");
        String minPrice = request.getParameter("minPrice");
        String maxPrice = request.getParameter("maxPrice");
        
        StringBuilder sql = new StringBuilder("SELECT * FROM product WHERE 1=1");
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND pname LIKE ?");
        }
        if (minPrice != null && !minPrice.trim().isEmpty()) {
            sql.append(" AND price >= ?");
        }
        if (maxPrice != null && !maxPrice.trim().isEmpty()) {
            sql.append(" AND price <= ?");
        }
        
        sql.append(" ORDER BY price ASC LIMIT 20");
        
        StringBuilder result = new StringBuilder("[");
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {
            
            int paramIndex = 1;
            if (keyword != null && !keyword.trim().isEmpty()) {
                pstmt.setString(paramIndex++, "%" + keyword + "%");
            }
            if (minPrice != null && !minPrice.trim().isEmpty()) {
                pstmt.setDouble(paramIndex++, Double.parseDouble(minPrice));
            }
            if (maxPrice != null && !maxPrice.trim().isEmpty()) {
                pstmt.setDouble(paramIndex++, Double.parseDouble(maxPrice));
            }
            
            ResultSet rs = pstmt.executeQuery();
            boolean first = true;
            
            while (rs.next()) {
                if (!first) result.append(",");
                first = false;
                
                result.append("{");
                result.append("\"id\":").append(rs.getInt("id")).append(",");
                result.append("\"pname\":\"").append(rs.getString("pname")).append("\",");
                result.append("\"specs\":\"").append(rs.getString("specs")).append("\",");
                result.append("\"price\":").append(rs.getDouble("price")).append(",");
                result.append("\"unit\":\"").append(rs.getString("unit")).append("\",");
                result.append("\"img_path\":\"").append(rs.getString("img_path") != null ? rs.getString("img_path") : "photo/one.jpg").append("\"");
                result.append("}");
            }
            
            rs.close();
            
        } catch (SQLException e) {
            out.write("{\"error\":\"数据库查询失败: " + e.getMessage() + "\"}");
            return;
        }
        
        result.append("]");
        out.write(result.toString());
    }
}