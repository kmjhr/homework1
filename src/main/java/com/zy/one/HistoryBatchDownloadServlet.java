package com.zy.one;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.apache.poi.xwpf.usermodel.*;

import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@WebServlet("/historyBatchDownload")
public class HistoryBatchDownloadServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            String[] batchNos = request.getParameterValues("batchNos");
            if (batchNos == null || batchNos.length == 0) {
                response.getWriter().write("请选择要下载的记录");
                return;
            }

            Connection conn = DBUtil.getConnection();
            StringBuilder sql = new StringBuilder("SELECT * FROM inquiry_batch WHERE batch_no IN (");
            for (int i = 0; i < batchNos.length; i++) {
                if (i > 0) sql.append(",");
                sql.append("?");
            }
            sql.append(")");

            PreparedStatement pstmt = conn.prepareStatement(sql.toString());
            for (int i = 0; i < batchNos.length; i++) {
                pstmt.setString(i + 1, batchNos[i]);
            }

            ResultSet rs = pstmt.executeQuery();

            // 创建Word文档
            XWPFDocument document = new XWPFDocument();

            // 添加标题
            XWPFParagraph title = document.createParagraph();
            title.setAlignment(ParagraphAlignment.CENTER);
            XWPFRun titleRun = title.createRun();
            titleRun.setText("历史报价记录");
            titleRun.setFontSize(16);
            titleRun.setBold(true);
            titleRun.setFontFamily("SimSun"); // 设置中文字体

            // 添加表格
            XWPFTable table = document.createTable();
            XWPFTableRow headerRow = table.getRow(0);
            setCellText(headerRow.getCell(0), "批次号");
            setCellText(headerRow.addNewTableCell(), "用户");
            setCellText(headerRow.addNewTableCell(), "总数量");
            setCellText(headerRow.addNewTableCell(), "预测总价");
            setCellText(headerRow.addNewTableCell(), "来源");
            setCellText(headerRow.addNewTableCell(), "时间");

            // 填充数据
            while (rs.next()) {
                XWPFTableRow dataRow = table.createRow();
                setCellText(dataRow.getCell(0), rs.getString("batch_no"));
                setCellText(dataRow.getCell(1), rs.getString("username"));
                setCellText(dataRow.getCell(2), String.valueOf(rs.getInt("total_quantity")));
                setCellText(dataRow.getCell(3), String.valueOf(rs.getDouble("total_price")));
                setCellText(dataRow.getCell(4), rs.getString("source"));
                setCellText(dataRow.getCell(5), rs.getString("create_time"));
            }

            // 设置响应头
            String fileName = "历史报价记录_" + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss")) + ".docx";
            response.setContentType("application/vnd.openxmlformats-officedocument.wordprocessingml.document");
            response.setCharacterEncoding("UTF-8");
            String encodedFileName = URLEncoder.encode(fileName, StandardCharsets.UTF_8);
            response.setHeader("Content-Disposition", "attachment;filename=" + encodedFileName + ";filename*=UTF-8''" + encodedFileName);

            // 写入响应
            OutputStream os = response.getOutputStream();
            document.write(os);
            os.flush();
            os.close();

            document.close();
            DBUtil.close(conn, pstmt, rs);
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("下载失败: " + e.getMessage());
        }
    }

    // 设置单元格文本并指定中文字体
    private void setCellText(XWPFTableCell cell, String text) {
        cell.removeParagraph(0); // 移除默认段落
        XWPFParagraph paragraph = cell.addParagraph();
        XWPFRun run = paragraph.createRun();
        run.setText(text);
        run.setFontFamily("SimSun"); // 设置中文字体
        run.setFontSize(10);
        paragraph.setAlignment(ParagraphAlignment.CENTER);
    }
}