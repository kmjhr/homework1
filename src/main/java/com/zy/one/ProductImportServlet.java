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
import java.util.ArrayList;
import java.util.List;

@WebServlet("/productImport")
@MultipartConfig(
    maxFileSize = 10 * 1024 * 1024,
    maxRequestSize = 50 * 1024 * 1024
)
public class ProductImportServlet extends HttpServlet {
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
            String sql = "INSERT INTO product(pname, price, intro, spec, img_path) VALUES(?, ?, ?, ?, ?)";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                    Row row = sheet.getRow(i);
                    if (row == null) continue;

                    String pname = getCellValueAsString(row.getCell(0));
                    double price = getCellValueAsDouble(row.getCell(1));
                    String intro = getCellValueAsString(row.getCell(2));
                    String specs = getCellValueAsString(row.getCell(3));
                    String photo = getCellValueAsString(row.getCell(4));

                    if (pname == null || pname.isEmpty()) continue;

                    pstmt.setString(1, pname);
                    pstmt.setDouble(2, price);
                    pstmt.setString(3, intro);
                    pstmt.setString(4, specs);
                    pstmt.setString(5, photo);
                    pstmt.addBatch();
                }
                pstmt.executeBatch();
            }

            resp.sendRedirect("productList");
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Import failed: " + e.getMessage());
        }
    }

    private String getCellValueAsString(Cell cell) {
        if (cell == null) return "";
        switch (cell.getCellType()) {
            case STRING: return cell.getStringCellValue();
            case NUMERIC: return String.valueOf(cell.getNumericCellValue());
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
