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
import java.util.HashMap;
import java.util.Map;

@WebServlet("/inquiryDetail")
public class InquiryDetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            // 1. 登录校验
            HttpSession session = req.getSession();
            String username = (String) session.getAttribute("loginUser");
            if (username == null) {
                resp.sendRedirect("login1.jsp");
                return;
            }

            // 2. 获取批次号
            String batchNo = req.getParameter("batchNo");
            if (batchNo == null || batchNo.isEmpty()) {
                resp.getWriter().write("参数错误！");
                return;
            }

            Connection conn = DBUtil.getConnection();
            // ===================== 查询批次主信息【升级：新增所有扩展字段】=====================
            String batchSql = "SELECT * FROM inquiry_batch WHERE batch_no=? AND username=?";
            PreparedStatement pstmt1 = conn.prepareStatement(batchSql);
            pstmt1.setString(1, batchNo);
            pstmt1.setString(2, username);
            ResultSet rs1 = pstmt1.executeQuery();
            Map<String, Object> batch = null;
            if (rs1.next()) {
                batch = new HashMap<>();
                batch.put("batch_no", rs1.getString("batch_no"));
                batch.put("username", rs1.getString("username"));
                batch.put("total_quantity", rs1.getInt("total_quantity"));
                batch.put("total_price", rs1.getDouble("total_price"));
                batch.put("status", rs1.getString("status"));
                batch.put("create_time", rs1.getString("create_time"));
                // 新增：用户备注、员工报价、员工备注、处理状态、上传文件路径
                batch.put("user_remark", rs1.getString("user_remark"));
                batch.put("staff_price", rs1.getDouble("staff_price"));
                batch.put("staff_remark", rs1.getString("staff_remark"));
                batch.put("handle_status", rs1.getString("handle_status"));
                batch.put("file_path", rs1.getString("file_path"));
            }
            rs1.close();
            pstmt1.close();

            // ===================== 查询产品明细（核心！）=====================
            String itemSql = "SELECT * FROM inquiry_item WHERE batch_no=?";
            PreparedStatement pstmt2 = conn.prepareStatement(itemSql);
            pstmt2.setString(1, batchNo);
            ResultSet rs2 = pstmt2.executeQuery();
            ArrayList<Map<String, Object>> itemList = new ArrayList<>();
            while (rs2.next()) {
                Map<String, Object> item = new HashMap<>();
                item.put("product_name", rs2.getString("product_name"));
                item.put("quantity", rs2.getInt("quantity"));
                item.put("unit_price", rs2.getDouble("unit_price"));
                item.put("total_price", rs2.getDouble("total_price"));
                itemList.add(item);
            }

            // 关闭资源
            rs2.close();
            pstmt2.close();
            conn.close();

            // 3. 把数据传给页面
            req.setAttribute("batch", batch);
            req.setAttribute("itemList", itemList);
            req.getRequestDispatcher("/inquiryDetail.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}