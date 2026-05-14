package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Map;

@WebServlet("/productEdit")
public class ProductEditServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            Connection conn = DBUtil.getConnection();
            PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM product WHERE id=?");
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                req.setAttribute("product", Map.of(
                        "id", rs.getInt("id"),
                        "pname", rs.getString("pname"),
                        "price", rs.getDouble("price"),
                        "intro", rs.getString("intro"),
                        "specs", rs.getString("spec") == null ? "" : rs.getString("spec"),
                        "photo", rs.getString("img_path") == null ? "" : rs.getString("img_path")
                ));
            }
            req.getRequestDispatcher("/productEdit.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        try {
            HttpSession session = req.getSession();
            String role = (String) session.getAttribute("loginRole");
            if (role == null || !role.equals("staff")) {
                resp.getWriter().write("无权限");
                return;
            }

            int id = Integer.parseInt(req.getParameter("id"));
            String pname = req.getParameter("pname");
            double price = Double.parseDouble(req.getParameter("price"));
            String intro = req.getParameter("intro");
            String specs = req.getParameter("specs");
            String photo = req.getParameter("photo");

            Connection conn = DBUtil.getConnection();
            String sql = "UPDATE product SET pname=?,price=?,intro=?,spec=?,img_path=? WHERE id=?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, pname);
            pstmt.setDouble(2, price);
            pstmt.setString(3, intro);
            pstmt.setString(4, specs);
            pstmt.setString(5, photo);
            pstmt.setInt(6, id);
            pstmt.executeUpdate();

            resp.sendRedirect("productList");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}