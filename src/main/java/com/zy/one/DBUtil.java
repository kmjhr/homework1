package com.zy.one; 

import java.sql.Connection; 
import java.sql.DriverManager; 
import java.sql.PreparedStatement; 
import java.sql.ResultSet; 
import java.sql.Statement; 

public class DBUtil { 
    // 云端数据库配置（和你Workbench连接参数完全一致） 
    private static final String HOST = "124.71.33.192"; 
    private static final String PORT = "3306"; 
    private static final String DB_NAME = "cctsystem";//需要自动创建的库 
    private static final String USER = "root"; 
    private static final String PWD = "Hf12345678@"; 

    // 不带库名URL：用来创建数据库 
    private static final String URL_CREATE = "jdbc:mysql://"+HOST+":"+PORT+"?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true"; 
    // 带cctsystem库URL：项目业务连接使用 
    private static final String URL_CONN = "jdbc:mysql://"+HOST+":"+PORT+"/"+DB_NAME+"?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true&characterEncoding=utf8"; 

    static{ 
        try{ 
            Class.forName("com.mysql.cj.jdbc.Driver"); 
            createDB();//静态代码块启动自动建库 
            createTables();//自动创建表结构 
        }catch(Exception e){ 
            e.printStackTrace(); 
        } 
    } 

    //自动创建cctsystem数据库 
    private static void createDB(){ 
        try(Connection conn = DriverManager.getConnection(URL_CREATE,USER,PWD); 
            Statement st = conn.createStatement()){ 
            //不存在才创建，指定utf8mb4字符集 
            String createSql = "CREATE DATABASE IF NOT EXISTS "+DB_NAME+" DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci"; 
            st.execute(createSql); 
            System.out.println("✅ cctsystem数据库创建完成/已存在（云端124.71.33.192）"); 
        }catch(Exception e){ 
            System.err.println("❌ 数据库创建异常"); 
            e.printStackTrace(); 
        } 
    } 

    //自动创建表结构 
    private static void createTables(){ 
        try(Connection conn = DriverManager.getConnection(URL_CONN,USER,PWD); 
            Statement st = conn.createStatement()){ 
            
            // 用户表 
            String userTable = "CREATE TABLE IF NOT EXISTS `user` (" + 
                "`id` INT AUTO_INCREMENT PRIMARY KEY," + 
                "`username` VARCHAR(50) NOT NULL UNIQUE," + 
                "`password` VARCHAR(50) NOT NULL," + 
                "`company` VARCHAR(100) DEFAULT '个人客户'," + 
                "`role` VARCHAR(20) DEFAULT 'user'" + 
                ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci"; 
            st.execute(userTable); 
            System.out.println("✅ user表创建完成/已存在"); 

            // 询价批次表 
            String batchTable = "CREATE TABLE IF NOT EXISTS `inquiry_batch` (" + 
                "`batch_no` VARCHAR(50) NOT NULL PRIMARY KEY," + 
                "`username` VARCHAR(50) NOT NULL," + 
                "`total_quantity` INT DEFAULT 0," + 
                "`total_price` DECIMAL(12,2) DEFAULT 0.00," + 
                "`status` VARCHAR(20) DEFAULT '待报价'," + 
                "`create_time` DATETIME DEFAULT CURRENT_TIMESTAMP," + 
                "`user_remark` TEXT," + 
                "`staff_price` DECIMAL(12,2) DEFAULT 0.00," + 
                "`staff_remark` TEXT," + 
                "`handle_status` VARCHAR(20) DEFAULT '待处理'," + 
                "`file_path` VARCHAR(255)," + 
                "`is_history` TINYINT(1) DEFAULT 0," + 
                "`is_favorite` INT DEFAULT 0," + 
                "`source` VARCHAR(50) DEFAULT '系统提交'" + 
                ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci"; 
            st.execute(batchTable); 
            System.out.println("✅ inquiry_batch表创建完成/已存在"); 

            // 询价明细表 
            String itemTable = "CREATE TABLE IF NOT EXISTS `inquiry_item` (" + 
                "`id` INT AUTO_INCREMENT PRIMARY KEY," + 
                "`batch_no` VARCHAR(50) NOT NULL," + 
                "`product_name` VARCHAR(100) NOT NULL," + 
                "`quantity` INT NOT NULL," + 
                "`unit_price` DECIMAL(12,2) DEFAULT 0.00," + 
                "`total_price` DECIMAL(12,2) DEFAULT 0.00," + 
                "FOREIGN KEY (`batch_no`) REFERENCES `inquiry_batch`(`batch_no`) ON DELETE CASCADE" + 
                ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci"; 
            st.execute(itemTable); 
            System.out.println("✅ inquiry_item表创建完成/已存在"); 

            // 产品表 
            String productTable = "CREATE TABLE IF NOT EXISTS `product` (" + 
                "`id` INT AUTO_INCREMENT PRIMARY KEY," + 
                "`pname` VARCHAR(100) NOT NULL," + 
                "`price` DECIMAL(10,2) NOT NULL," + 
                "`intro` TEXT," + 
                "`spec` VARCHAR(255)," + 
                "`img_path` VARCHAR(255) DEFAULT 'default.jpg'" + 
                ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci"; 
            st.execute(productTable); 
            System.out.println("✅ product表创建完成/已存在"); 

            // 创建索引 
            try { 
                st.execute("CREATE INDEX IF NOT EXISTS idx_inquiry_batch_username ON inquiry_batch(username)"); 
                st.execute("CREATE INDEX IF NOT EXISTS idx_inquiry_item_batch_no ON inquiry_item(batch_no)"); 
                st.execute("CREATE INDEX IF NOT EXISTS idx_inquiry_item_product_name ON inquiry_item(product_name)"); 
                System.out.println("✅ 索引创建完成/已存在"); 
            } catch (Exception e) { 
                System.out.println("ℹ️ 索引已存在，跳过创建"); 
            } 

            // 初始化员工账户（不存在则创建，密码使用MD5加密） 
            String checkStaffSql = "SELECT COUNT(*) FROM user WHERE username = 'admit'"; 
            try (PreparedStatement checkStmt = conn.prepareStatement(checkStaffSql)) { 
                ResultSet rs = checkStmt.executeQuery(); 
                if (rs.next() && rs.getInt(1) == 0) { 
                    String md5Password = MD5Util.encode("123"); 
                    String insertStaffSql = "INSERT INTO user(username, password, company, role) VALUES ('admit', '" + md5Password + "', '系统管理员', 'staff')"; 
                    st.execute(insertStaffSql); 
                    System.out.println("✅ 员工账户 admit 创建完成"); 
                } else { 
                    System.out.println("ℹ️ 员工账户 admit 已存在，跳过创建"); 
                } 
            } 

            System.out.println("✅ 所有表结构初始化完成！"); 

        }catch(Exception e){ 
            System.err.println("❌ 表结构创建异常"); 
            e.printStackTrace(); 
        } 
    } 

    //获取数据库连接 
    public static Connection getConnection() throws Exception{ 
        return DriverManager.getConnection(URL_CONN,USER,PWD); 
    } 

    //关闭资源重载方法（保留你原有关闭逻辑） 
    public static void close(Connection conn) { 
        close(conn, null, null); 
    } 
    public static void close(Connection conn, PreparedStatement pstmt) { 
        close(conn, pstmt, null); 
    } 
    public static void close(Connection conn, PreparedStatement pstmt, ResultSet rs) { 
        try {if(rs!=null)rs.close();}catch(Exception e){e.printStackTrace();} 
        try {if(pstmt!=null)pstmt.close();}catch(Exception e){e.printStackTrace();} 
        try {if(conn!=null)conn.close();}catch(Exception e){e.printStackTrace();} 
    } 
} 
