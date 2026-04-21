package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/companyPrice")
public class CompanyPriceServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            double price = Double.parseDouble(req.getParameter("company_price"));
            conn = DBUtil.getConnection();
            String sql = "UPDATE inquiry SET company_price=?, status='已报价' WHERE id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setDouble(1, price);
            pstmt.setInt(2, id);
            pstmt.executeUpdate();
            resp.sendRedirect("companyPrice");
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
}