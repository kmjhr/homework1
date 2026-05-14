package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/productAdd")
public class ProductAddServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        try {
            HttpSession session = req.getSession();
            String role = (String) session.getAttribute("loginRole");
            if (role == null || !role.equals("staff")) {
                resp.getWriter().write("无权限");
                return;
            }

            String pname = req.getParameter("pname");
            double price = Double.parseDouble(req.getParameter("price"));
            String intro = req.getParameter("intro");
            String specs = req.getParameter("specs");
            String photo = req.getParameter("photo");

            Connection conn = DBUtil.getConnection();
            String sql = "INSERT INTO product(pname,price,intro,spec,img_path) VALUES(?,?,?,?,?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, pname);
            pstmt.setDouble(2, price);
            pstmt.setString(3, intro);
            pstmt.setString(4, specs);
            pstmt.setString(5, photo);
            pstmt.executeUpdate();

            resp.sendRedirect("productList");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}