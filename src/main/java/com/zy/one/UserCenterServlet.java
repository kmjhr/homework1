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

@WebServlet("/userCenter")
public class UserCenterServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
        try {
            // 1. 解决编码问题
            req.setCharacterEncoding("UTF-8");
            resp.setContentType("text/html;charset=UTF-8");

            // 2. 登录校验
            HttpSession session = req.getSession();
            String username = (String) session.getAttribute("loginUser");
            if (username == null) {
                resp.sendRedirect("login1.jsp");
                return;
            }

            // 3. 查询新表：inquiry_batch（替换旧表inquiry）
            Connection conn = DBUtil.getConnection();
            String sql = "SELECT * FROM inquiry_batch WHERE username=? ORDER BY create_time DESC";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();

            ArrayList<Map<String, Object>> list = new ArrayList<>();
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("batch_no", rs.getString("batch_no"));
                map.put("total_quantity", rs.getInt("total_quantity"));
                map.put("total_price", rs.getDouble("total_price"));
                map.put("status", rs.getString("status"));
                list.add(map);
            }

            // 4. 存入数据，转发到询价页
            req.setAttribute("list", list);
            req.getRequestDispatcher("/productOption").forward(req, resp);

            // 5. 关闭资源
            rs.close();
            pstmt.close();
            conn.close();

        } catch (Exception e) {
            // 异常会打印控制台，同时跳转到页面，不会空白
            e.printStackTrace();
            try {
                req.getRequestDispatcher("/productOption").forward(req, resp);
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}