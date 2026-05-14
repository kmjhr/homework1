package com.zy.one;

import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

@WebServlet("/staffInquiryDetail")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10) // 最大10M
public class StaffInquiryDetailServlet extends HttpServlet {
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

            // 查询批次信息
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
                }
            }

            // 查询产品明细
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
                    
                    // 查询该产品的历史最高价、最低价和平均价，作为参考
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
            req.getRequestDispatcher("/staffInquiryDetail.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            String batchNo = req.getParameter("batchNo");
            String staffPrice = req.getParameter("staff_price");
            String staffRemark = req.getParameter("staff_remark");
            String action = req.getParameter("action");
            String isHistory = req.getParameter("isHistory"); // 获取收藏复选框

            // ===================== 修复：文件上传核心逻辑 =====================
            String fileName = null;
            Part filePart = req.getPart("file");
            if (filePart != null && filePart.getSize() > 0) {
                // 1. 兼容全浏览器获取文件名
                String originalFilename = filePart.getSubmittedFileName();
                // 2. 生成唯一文件名，防止重复
                fileName = UUID.randomUUID() + "_" + originalFilename;

                // 3. 获取项目upload真实路径，自动创建文件夹（关键修复）
                String uploadPath = getServletContext().getRealPath("/upload");
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();

                // 4. 写入文件
                filePart.write(uploadPath + File.separator + fileName);
            }

            // ===================== 修复：数据库更新 =====================
            try (Connection conn = DBUtil.getConnection()) {
                String sql = "UPDATE inquiry_batch SET staff_price=?,staff_remark=?,file_path=?,handle_status=?,status=?,is_favorite=? WHERE batch_no=?";
                try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                    pstmt.setDouble(1, Double.parseDouble(staffPrice));
                    pstmt.setString(2, staffRemark);
                    pstmt.setString(3, fileName); 
                    pstmt.setString(4, action.equals("audit") ? "已审核" : "已打回");
                    pstmt.setString(5, action.equals("audit") ? "已报价" : "已打回");
                    pstmt.setInt(6, "1".equals(isHistory) ? 1 : 0); // 设置是否收藏
                    pstmt.setString(7, batchNo);
                    pstmt.executeUpdate();
                }
            }

            resp.getWriter().write("<script>alert('操作成功！');location.href='staffInquiryList'</script>");

        } catch (Exception e) {
            e.printStackTrace();
            try {
                resp.getWriter().write("<script>alert('操作失败："+e.getMessage()+"');history.back();</script>");
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}