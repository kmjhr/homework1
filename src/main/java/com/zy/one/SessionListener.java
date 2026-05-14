package com.zy.one;

import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.logging.Logger;

@WebListener
public class SessionListener implements HttpSessionListener {
    
    private static final Logger logger = Logger.getLogger(SessionListener.class.getName());
    private static final AtomicInteger activeSessionCount = new AtomicInteger(0);

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        int count = activeSessionCount.incrementAndGet();
        HttpSession session = se.getSession();
        
        logger.info("🔹 新会话创建: " + session.getId());
        logger.info("   当前在线用户数: " + count);
        
        // 设置会话最大不活动时间为30分钟
        session.setMaxInactiveInterval(30 * 60);
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        int count = activeSessionCount.decrementAndGet();
        HttpSession session = se.getSession();
        
        logger.info("🔸 会话销毁: " + session.getId());
        logger.info("   当前在线用户数: " + count);
    }

    public static int getActiveSessionCount() {
        return activeSessionCount.get();
    }
}