package com.zy.one;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * 日志过滤器
 * 功能：记录每个请求的访问日志（URL、IP地址、访问时间）
 */
@WebFilter("/*")
public class LogFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("日志过滤器初始化");
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        // 记录访问日志
        String ip = getClientIp(httpRequest);
        String uri = httpRequest.getRequestURI();
        String method = httpRequest.getMethod();
        String queryString = httpRequest.getQueryString();
        String time = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());

        String logMessage = String.format("[%s] IP: %s | %s %s | URI: %s",
                time, ip, method, queryString != null ? "?" + queryString : "", uri);

        // 排除静态资源，只记录业务请求
        if (!uri.endsWith(".css") && !uri.endsWith(".js") && !uri.endsWith(".jpg")
            && !uri.endsWith(".png") && !uri.endsWith(".gif") && !uri.endsWith(".ico")) {
            System.out.println(logMessage);
        }

        // 继续执行过滤器链
        chain.doFilter(request, response);
    }

    /**
     * 获取客户端真实IP地址
     */
    private String getClientIp(HttpServletRequest request) {
        String ip = request.getHeader("X-Forwarded-For");
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("Proxy-Client-IP");
        }
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("WL-Proxy-Client-IP");
        }
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getRemoteAddr();
        }
        // 多级代理时取第一个IP
        if (ip != null && ip.contains(",")) {
            ip = ip.split(",")[0].trim();
        }
        return ip;
    }

    @Override
    public void destroy() {
        System.out.println("日志过滤器销毁");
    }
}
