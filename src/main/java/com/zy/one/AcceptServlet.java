package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/accept")
public class AcceptServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            // 区分用户/员工的accept操作
            HttpSession session = req.getSession();
            String role = (String) session.getAttribute("loginRole");
            int id = Integer.parseInt(req.getParameter("id"));

            conn = DBUtil.getConnection();
            if ("staff".equals(role)) {
                // 员工接单：状态改为「已接收」
                String sql = "UPDATE inquiry SET status='已接收' WHERE id=?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, id);
                pstmt.executeUpdate();
                resp.sendRedirect("staffInquiryList"); // 员工跳回自己的列表
            } else {
                // 普通用户确认报价：状态改为「已确认」
                String sql = "UPDATE inquiry SET status='已确认' WHERE id=?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, id);
                pstmt.executeUpdate();
                resp.sendRedirect("userCenter"); // 用户跳回自己的列表
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
}