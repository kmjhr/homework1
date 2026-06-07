package com.zy.one;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

/**
 * Application监听器
 * 功能：统计网站总访问次数
 */
@WebListener
public class VisitCounterListener implements ServletContextListener {

    // 使用Application作用域存储访问次数
    public static final String VISIT_COUNT_KEY = "totalVisitCount";

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // 初始化访问次数为0
        sce.getServletContext().setAttribute(VISIT_COUNT_KEY, 0);
        System.out.println("网站访问计数器已初始化");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // 应用关闭时的处理
        System.out.println("网站访问计数器已销毁");
    }
}
