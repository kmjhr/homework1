package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

@WebServlet("/inquiry")
public class InquiryServlet extends HttpServlet {

    // 统一处理GET和POST
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        try {
            // 编码设置
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            // 登录校验
            HttpSession session = req.getSession();
            String username = (String) session.getAttribute("loginUser");
            if (username == null) {
                resp.getWriter().write("请先登录！");
                return;
            }

            // 区分操作：撤销询价 / 提交询价
            String type = req.getParameter("type");
            Connection conn = DBUtil.getConnection();

            // ===================== 1. 撤销询价 =====================
            if ("cancel".equals(type)) {
                String batchNo = req.getParameter("batchNo");
                String sql = "UPDATE inquiry_batch SET status='已撤销' WHERE batch_no=? AND username=? AND status='待报价'";
                try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                    pstmt.setString(1, batchNo);
                    pstmt.setString(2, username);
                    pstmt.executeUpdate();
                }
                conn.close();
                resp.sendRedirect("userCenter");
                return;
            }

            // ===================== 2. 提交询价（新表 + 新增用户备注） =====================
            String[] productNames = req.getParameterValues("product_name[]");
            String[] quantities = req.getParameterValues("quantity[]");
            // 【新增1】接收前端传来的用户备注
            String userRemark = req.getParameter("user_remark");

            if (productNames == null || quantities == null || productNames.length != quantities.length) {
                resp.getWriter().write("请选择产品并填写数量！");
                return;
            }

            // 自动合并重复产品（数量叠加）
            Map<String, Integer> productMap = new HashMap<>();
            for (int i = 0; i < productNames.length; i++) {
                String name = productNames[i].trim();
                int qty = Integer.parseInt(quantities[i].trim());
                if (qty > 0) {
                    productMap.put(name, productMap.getOrDefault(name, 0) + qty);
                }
            }

            // 生成批次号
            String batchNo = UUID.randomUUID().toString().substring(0, 8);
            int totalQuantity = 0;
            double totalAllPrice = 0;

            // 获取各产品单价并计算总预测价
            Map<String, Double> priceMap = new HashMap<>();
            String priceSql = "SELECT pname, price FROM product";
            try (PreparedStatement pstmt = conn.prepareStatement(priceSql);
                 ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    priceMap.put(rs.getString("pname"), rs.getDouble("price"));
                }
            }

            for (Map.Entry<String, Integer> entry : productMap.entrySet()) {
                totalQuantity += entry.getValue();
                double unitPrice = priceMap.getOrDefault(entry.getKey(), 0.0);
                totalAllPrice += entry.getValue() * unitPrice;
            }

            // 【新增2】修改SQL，插入 user_remark 和 source 字段
            String batchSql = "INSERT INTO inquiry_batch(batch_no,username,total_quantity,total_price,status,user_remark,source) VALUES(?,?,?,?,?,?,?)";
            try (PreparedStatement pstmt = conn.prepareStatement(batchSql)) {
                pstmt.setString(1, batchNo);
                pstmt.setString(2, username);
                pstmt.setInt(3, totalQuantity);
                pstmt.setDouble(4, totalAllPrice);
                pstmt.setString(5, "待报价");
                // 【新增3】设置备注参数
                pstmt.setString(6, userRemark);
                pstmt.setString(7, "系统提交");
                pstmt.executeUpdate();
            }

            // 插入产品明细表
            String itemSql = "INSERT INTO inquiry_item(batch_no,product_name,quantity,unit_price,total_price) VALUES(?,?,?,?,?)";
            try (PreparedStatement pstmt = conn.prepareStatement(itemSql)) {
                for (Map.Entry<String, Integer> entry : productMap.entrySet()) {
                    double unitPrice = priceMap.getOrDefault(entry.getKey(), 0.0);
                    pstmt.setString(1, batchNo);
                    pstmt.setString(2, entry.getKey());
                    pstmt.setInt(3, entry.getValue());
                    pstmt.setDouble(4, unitPrice);
                    pstmt.setDouble(5, entry.getValue() * unitPrice);
                    pstmt.addBatch();
                }
                pstmt.executeBatch();
            }

            // 关闭资源并跳转
            conn.close();
            resp.sendRedirect("userCenter");

        } catch (Exception e) {
            e.printStackTrace();
            try {
                resp.getWriter().write("操作失败：" + e.getMessage());
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}