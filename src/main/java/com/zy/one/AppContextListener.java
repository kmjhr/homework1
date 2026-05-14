package com.zy.one;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.logging.Logger;

@WebListener
public class AppContextListener implements ServletContextListener {
    
    private static final Logger logger = Logger.getLogger(AppContextListener.class.getName());

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();
        
        logger.info("========== 应用启动初始化 ==========");
        
        // 测试数据库连接
        try (Connection conn = DBUtil.getConnection()) {
            if (conn != null) {
                logger.info("✅ 数据库连接成功");
                context.setAttribute("dbStatus", "connected");
            }
        } catch (SQLException e) {
            logger.severe("❌ 数据库连接失败: " + e.getMessage());
            context.setAttribute("dbStatus", "disconnected");
        }
        
        // 设置应用基本信息
        context.setAttribute("appName", "环球贸易管理系统");
        context.setAttribute("appVersion", "1.0.0");
        context.setAttribute("appStartTime", System.currentTimeMillis());
        
        logger.info("✅ 应用初始化完成");
        logger.info("==================================");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        logger.info("========== 应用正在关闭 ==========");
        
        // 清理资源
        ServletContext context = sce.getServletContext();
        context.removeAttribute("dbStatus");
        context.removeAttribute("appName");
        context.removeAttribute("appVersion");
        context.removeAttribute("appStartTime");
        
        logger.info("✅ 应用资源已释放");
        logger.info("==================================");
    }
}