package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Arrays;
import java.util.stream.Collectors;
//批量删除
@WebServlet("/historyBatchDelete")
public class HistoryBatchDeleteServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            String role = (String) req.getSession().getAttribute("loginRole");
            if (role == null || !role.equals("staff")) {
                resp.sendRedirect("login1.jsp");
                return;
            }

            String batchNosStr = req.getParameter("batchNos");
            if (batchNosStr == null || batchNosStr.trim().isEmpty()) {
                resp.getWriter().write("<script>alert('请输入要删除的批次号！');history.back();</script>");
                return;
            }

            String[] batchNos = Arrays.stream(batchNosStr.split(","))
                    .map(String::trim)
                    .filter(s -> !s.isEmpty())
                    .toArray(String[]::new);

            if (batchNos.length == 0) {
                resp.getWriter().write("<script>alert('请输入有效的批次号！');history.back();</script>");
                return;
            }

            Connection conn = DBUtil.getConnection();
            StringBuilder placeholders = new StringBuilder();
            for (int i = 0; i < batchNos.length; i++) {
                placeholders.append(i > 0 ? ",?" : "?");
            }

            String deleteItemSql = "DELETE FROM inquiry_item WHERE batch_no IN (" + placeholders + ")";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteItemSql)) {
                for (int i = 0; i < batchNos.length; i++) {
                    pstmt.setString(i + 1, batchNos[i]);
                }
                pstmt.executeUpdate();
            }

            String deleteBatchSql = "DELETE FROM inquiry_batch WHERE batch_no IN (" + placeholders + ")";
            try (PreparedStatement pstmt = conn.prepareStatement(deleteBatchSql)) {
                for (int i = 0; i < batchNos.length; i++) {
                    pstmt.setString(i + 1, batchNos[i]);
                }
                pstmt.executeUpdate();
            }

            resp.getWriter().write("<script>alert('成功删除 " + batchNos.length + " 条记录！');location.href='historyInquiryList'</script>");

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