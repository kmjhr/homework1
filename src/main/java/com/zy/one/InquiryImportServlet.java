package com.zy.one;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import java.util.Date;

@WebServlet("/inquiryImport")
@MultipartConfig
public class InquiryImportServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Part filePart = req.getPart("excelFile");
        if (filePart == null || filePart.getSize() == 0) {
            resp.getWriter().write("Please select a file.");
            return;
        }

        try (InputStream is = filePart.getInputStream();
             Workbook workbook = new XSSFWorkbook(is);
             Connection conn = DBUtil.getConnection()) {
            
            Sheet sheet = workbook.getSheetAt(0);
            String sqlBatch = "INSERT INTO inquiry_batch(batch_no, username, total_quantity, total_price, status, create_time, staff_price, is_history, is_favorite, source) VALUES(?, ?, ?, ?, ?, ?, ?, 1, 0, 'Excel导入')";
            String sqlItem = "INSERT INTO inquiry_item(batch_no, product_name, quantity, unit_price, total_price) VALUES(?, ?, ?, ?, ?)";
            
            try (PreparedStatement pstmtBatch = conn.prepareStatement(sqlBatch);
                 PreparedStatement pstmtItem = conn.prepareStatement(sqlItem)) {
                
                for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                    Row row = sheet.getRow(i);
                    if (row == null) continue;

                    // 1. 获取主表数据
                    String batchNo = getCellValueAsString(row.getCell(0));
                    String username = getCellValueAsString(row.getCell(1));
                    int totalQuantity = (int) getCellValueAsDouble(row.getCell(2));
                    double totalPrice = getCellValueAsDouble(row.getCell(3));
                    String status = getCellValueAsString(row.getCell(4));
                    String createTimeStr = getCellValueAsString(row.getCell(5));
                    double staffPrice = getCellValueAsDouble(row.getCell(6));
                    
                    // 2. 获取明细表数据（假设 Excel 中增加了产品名和单价列，方便关联）
                    String productName = getCellValueAsString(row.getCell(7)); // 第8列：产品名
                    double unitPrice = getCellValueAsDouble(row.getCell(8));    // 第9列：单价

                    if (batchNo == null || batchNo.isEmpty() || productName == null || productName.isEmpty()) continue;

                    // 插入主表批次
                    pstmtBatch.setString(1, batchNo);
                    pstmtBatch.setString(2, username);
                    pstmtBatch.setInt(3, totalQuantity);
                    pstmtBatch.setDouble(4, totalPrice);
                    pstmtBatch.setString(5, status);
                    
                    if (createTimeStr == null || createTimeStr.isEmpty()) {
                        pstmtBatch.setTimestamp(6, new Timestamp(new Date().getTime()));
                    } else {
                        try {
                            pstmtBatch.setTimestamp(6, Timestamp.valueOf(createTimeStr));
                        } catch (Exception e) {
                            pstmtBatch.setTimestamp(6, new Timestamp(new Date().getTime()));
                        }
                    }
                    pstmtBatch.setDouble(7, staffPrice);
                    pstmtBatch.addBatch();

                    // 插入明细表（这一步非常关键，否则产品历史查不到）
                    pstmtItem.setString(1, batchNo);
                    pstmtItem.setString(2, productName);
                    pstmtItem.setInt(3, totalQuantity); // 假设导入时一单对应一品，数量取总数
                    pstmtItem.setDouble(4, unitPrice);
                    pstmtItem.setDouble(5, totalQuantity * unitPrice);
                    pstmtItem.addBatch();
                }
                pstmtBatch.executeBatch();
                pstmtItem.executeBatch();
            }

            resp.sendRedirect("historyInquiryList");
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Import failed: " + e.getMessage());
        }
    }

    private String getCellValueAsString(Cell cell) {
        if (cell == null) return "";
        switch (cell.getCellType()) {
            case STRING: return cell.getStringCellValue();
            case NUMERIC: 
                if (DateUtil.isCellDateFormatted(cell)) {
                    return new Timestamp(cell.getDateCellValue().getTime()).toString();
                }
                return String.valueOf(cell.getNumericCellValue());
            case BOOLEAN: return String.valueOf(cell.getBooleanCellValue());
            case FORMULA: return cell.getCellFormula();
            default: return "";
        }
    }

    private double getCellValueAsDouble(Cell cell) {
        if (cell == null) return 0.0;
        if (cell.getCellType() == CellType.NUMERIC) {
            return cell.getNumericCellValue();
        } else if (cell.getCellType() == CellType.STRING) {
            try {
                return Double.parseDouble(cell.getStringCellValue());
            } catch (NumberFormatException e) {
                return 0.0;
            }
        }
        return 0.0;
    }
}
