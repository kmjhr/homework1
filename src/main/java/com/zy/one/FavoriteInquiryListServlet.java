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

@WebServlet("/favoriteInquiryList")
public class FavoriteInquiryListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            HttpSession session = req.getSession();
            String role = (String) session.getAttribute("loginRole");
            if (role == null || !role.equals("staff")) {
                resp.sendRedirect("login1.jsp");
                return;
            }

            String keyword = req.getParameter("keyword");
            // 收藏报价库：仅展示 is_favorite=1 的记录
            StringBuilder sql = new StringBuilder("SELECT * FROM inquiry_batch WHERE is_favorite=1");
            ArrayList<Object> params = new ArrayList<>();

            if (keyword != null && !keyword.trim().isEmpty()) {
                sql.append(" AND (batch_no LIKE ? OR username LIKE ?)");
                params.add("%" + keyword.trim() + "%");
                params.add("%" + keyword.trim() + "%");
            }
            sql.append(" ORDER BY create_time DESC");

            Connection conn = DBUtil.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql.toString());
            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }
            ResultSet rs = pstmt.executeQuery();

            List<StaffInquiryListServlet.Inquiry> favoriteList = new ArrayList<>();
            while (rs.next()) {
                StaffInquiryListServlet.Inquiry in = new StaffInquiryListServlet.Inquiry();
                in.setBatchNo(rs.getString("batch_no"));
                in.setUsername(rs.getString("username"));
                in.setTotalQuantity(rs.getInt("total_quantity"));
                in.setTotalPrice(rs.getDouble("total_price"));
                in.setStatus(rs.getString("status"));
                in.setCreateTime(rs.getString("create_time"));
                in.setIsFavorite(rs.getInt("is_favorite"));
                in.setSource(rs.getString("source"));
                favoriteList.add(in);
            }

            rs.close();
            pstmt.close();
            conn.close();

            req.setAttribute("favoriteList", favoriteList);
            req.setAttribute("keyword", keyword);
            req.getRequestDispatcher("favoriteInquiryList.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
