package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;
//更新数据库中相应批次的收藏状态
@WebServlet("/favoriteAction")
public class FavoriteActionServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            String batchNo = req.getParameter("batchNo");
            String type = req.getParameter("type"); // add or remove

            Connection conn = DBUtil.getConnection();
            String sql = "UPDATE inquiry_batch SET is_favorite=? WHERE batch_no=?";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setInt(1, "add".equals(type) ? 1 : 0);
                pstmt.setString(2, batchNo);
                pstmt.executeUpdate();
            }
            conn.close();

            String redirect = "add".equals(type) ? "historyInquiryList" : "favoriteInquiryList";
            resp.sendRedirect(redirect);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
