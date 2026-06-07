package com.zy.one;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/fileDownload")
public class FileDownloadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取要下载的文件名
        String fileName = req.getParameter("filename");
        // 获取文件目录（photo 或 upload）
        String dir = req.getParameter("dir");
        if (dir == null || dir.trim().isEmpty()) {
            dir = "photo"; // 默认从photo目录下载
        }

        if (fileName == null || fileName.trim().isEmpty()) {
            resp.getWriter().write("请指定要下载的文件名");
            return;
        }

        // 根据目录参数选择不同的文件路径
        String resourcePath = "/" + dir + "/" + fileName;
        InputStream inputStream = getServletContext().getResourceAsStream(resourcePath);

        if (inputStream == null) {
            resp.getWriter().write("文件不存在: " + fileName);
            return;
        }

        // 设置响应类型为二进制流
        resp.setContentType("application/octet-stream;charset=UTF-8");

        // 设置响应头，attachment表示下载，filename指定下载文件名
        // 如果文件名是中文，需要URL编码
        String encodedFileName = URLEncoder.encode(fileName, StandardCharsets.UTF_8);
        resp.setHeader("Content-Disposition", "attachment;filename=" + encodedFileName + ";filename*=UTF-8''" + encodedFileName);

        // 设置内容大小
        resp.setContentLengthLong(inputStream.available());

        // 获取响应输出流
        try (OutputStream outputStream = resp.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = inputStream.read(buffer)) != -1) {
                outputStream.write(buffer, 0, bytesRead);
            }
            outputStream.flush();
        } finally {
            inputStream.close();
        }
    }
}