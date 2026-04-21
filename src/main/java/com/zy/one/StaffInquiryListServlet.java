package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/staffInquiryList")
public class StaffInquiryListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            // 1. 员工权限校验
            HttpSession session = req.getSession();
            String role = (String) session.getAttribute("loginRole");
            if (role == null || !role.equals("staff")) {
                resp.sendRedirect("login1.jsp");
                return;
            }

            // 2. 核心：查新表批次主表（按时间倒序）
            String sql = "SELECT * FROM inquiry_batch ORDER BY create_time DESC";
            Connection conn = DBUtil.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
            ResultSet rs = pstmt.executeQuery();

            List<Inquiry> inquiryList = new ArrayList<>();
            while (rs.next()) {
                Inquiry in = new Inquiry();
                in.setId(rs.getInt("id"));
                in.setBatchNo(rs.getString("batch_no"));
                in.setUsername(rs.getString("username"));
                in.setTotalQuantity(rs.getInt("total_quantity"));
                in.setTotalPrice(rs.getDouble("total_price"));
                in.setStatus(rs.getString("status"));
                in.setCreateTime(rs.getString("create_time"));
                inquiryList.add(in);
            }

            // 3. 关闭资源
            rs.close();
            pstmt.close();
            conn.close();

            // 4. 传数据给前端
            req.setAttribute("inquiryList", inquiryList);
            req.getRequestDispatcher("staffInquiryList.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            try {
                resp.getWriter().write("加载失败：" + e.getMessage());
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }

    // 内部类：适配新表字段
    public static class Inquiry {
        private int id;
        private String batchNo; // 批次号
        private String username;
        private int totalQuantity; // 总数量
        private double totalPrice; // 总价格
        private String status;
        private String createTime;

        // 生成 Getter/Setter
        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        public String getBatchNo() { return batchNo; }
        public void setBatchNo(String batchNo) { this.batchNo = batchNo; }
        public String getUsername() { return username; }
        public void setUsername(String username) { this.username = username; }
        public int getTotalQuantity() { return totalQuantity; }
        public void setTotalQuantity(int totalQuantity) { this.totalQuantity = totalQuantity; }
        public double getTotalPrice() { return totalPrice; }
        public void setTotalPrice(double totalPrice) { this.totalPrice = totalPrice; }
        public String getStatus() { return status; }
        public void setStatus(String status) { this.status = status; }
        public String getCreateTime() { return createTime; }
        public void setCreateTime(String createTime) { this.createTime = createTime; }
    }
}