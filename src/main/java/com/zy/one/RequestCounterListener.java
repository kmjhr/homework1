package com.zy.one;

import jakarta.servlet.ServletRequestEvent;
import jakarta.servlet.ServletRequestListener;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpServletRequest;

/**
 * Request监听器
 * 功能：统计每个页面的访问次数，增加网站总访问量
 */
@WebListener
public class RequestCounterListener implements ServletRequestListener {

    @Override
    public void requestInitialized(ServletRequestEvent sre) {
        // 当请求到达时，增加访问次数
        HttpServletRequest request = (HttpServletRequest) sre.getServletRequest();
        String uri = request.getRequestURI();

        // 排除静态资源请求，只统计页面访问
        if (!uri.endsWith(".css") && !uri.endsWith(".js") && !uri.endsWith(".jpg")
            && !uri.endsWith(".png") && !uri.endsWith(".gif") && !uri.endsWith(".ico")) {

            Integer count = (Integer) sre.getServletContext().getAttribute(
                VisitCounterListener.VISIT_COUNT_KEY);
            if (count == null) {
                count = 0;
            }
            sre.getServletContext().setAttribute(
                VisitCounterListener.VISIT_COUNT_KEY, count + 1);

            System.out.println("页面访问：" + uri + "，总访问次数：" + (count + 1));
        }
    }

    @Override
    public void requestDestroyed(ServletRequestEvent sre) {
        // 请求处理完毕
    }
}
