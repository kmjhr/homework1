package com.zy.one;

import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;

/**
 * Session监听器
 * 功能：统计当前在线用户数量
 */
@WebListener
public class OnlineUserListener implements HttpSessionListener {

    // 使用Application作用域存储在线用户数
    public static final String ONLINE_COUNT_KEY = "onlineUserCount";

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        // 当新session创建时，在线用户数+1
        Integer count = (Integer) se.getSession().getServletContext().getAttribute(ONLINE_COUNT_KEY);
        if (count == null) {
            count = 0;
        }
        se.getSession().getServletContext().setAttribute(ONLINE_COUNT_KEY, count + 1);
        System.out.println("用户上线，当前在线人数：" + (count + 1));
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        // 当session销毁时，在线用户数-1
        Integer count = (Integer) se.getSession().getServletContext().getAttribute(ONLINE_COUNT_KEY);
        if (count != null && count > 0) {
            se.getSession().getServletContext().setAttribute(ONLINE_COUNT_KEY, count - 1);
            System.out.println("用户下线，当前在线人数：" + (count - 1));
        }
    }
}
