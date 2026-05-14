package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/historyDelete")
public class HistoryDeleteServlet extends HttpServlet {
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
            if (batchNo == null || batchNo.trim().isEmpty()) {
                resp.getWriter().write("<script>alert('无效的批次号！');history.back();</script>");
                return;
            }

            Connection conn = DBUtil.getConnection();

            String deleteItemSql = "DELETE FROM inquiry_item WHERE batch_no=?";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteItemSql)) {
                pstmt.setString(1, batchNo);
                pstmt.executeUpdate();
            }

            String deleteBatchSql = "DELETE FROM inquiry_batch WHERE batch_no=?";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteBatchSql)) {
                pstmt.setString(1, batchNo);
                pstmt.executeUpdate();
            }

            resp.getWriter().write("<script>alert('删除成功！');location.href='historyInquiryList'</script>");

        } catch (Exception e) {
            e.printStackTrace();
            try {
                resp.getWriter().write("<script>alert('删除失败：" + e.getMessage() + "');history.back();</script>");
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}