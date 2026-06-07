package com.zy.one;

import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.File;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.UUID;

@WebServlet("/productAdd")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10) // 最大10M
public class ProductAddServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        try {
            req.setCharacterEncoding("UTF-8");
            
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
            
            // 处理图片上传
            String photo = "default.jpg"; // 默认图片
            Part filePart = req.getPart("photo");
            if (filePart != null && filePart.getSize() > 0) {
                // 获取原始文件名
                String originalFilename = filePart.getSubmittedFileName();
                // 生成唯一文件名
                String ext = originalFilename.substring(originalFilename.lastIndexOf("."));
                photo = UUID.randomUUID() + ext;
                
                // 保存到 photo 目录
                String uploadPath = getServletContext().getRealPath("/photo");
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                
                filePart.write(uploadPath + File.separator + photo);
            }

            Connection conn = DBUtil.getConnection();
            String sql = "INSERT INTO product(pname,price,intro,spec,img_path) VALUES(?,?,?,?,?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, pname);
            pstmt.setDouble(2, price);
            pstmt.setString(3, intro);
            pstmt.setString(4, specs);
            pstmt.setString(5, photo);
            pstmt.executeUpdate();
            DBUtil.close(conn, pstmt);

            resp.sendRedirect("productList");
        } catch (Exception e) {
            e.printStackTrace();
            try {
                resp.getWriter().write("<script>alert('添加失败："+e.getMessage()+"');history.back();</script>");
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}
