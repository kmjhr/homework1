<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<html>
<head>
    <title>系统异常 - 贸易管理系统</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        .error-container {
            text-align: center;
            padding: 60px 40px;
            margin: 80px auto;
            max-width: 600px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        }
        .error-icon {
            font-size: 100px;
            margin-bottom: 30px;
        }
        .error-title {
            font-size: 28px;
            color: var(--primary-color);
            margin-bottom: 20px;
            font-weight: 600;
        }
        .error-msg {
            color: var(--text-sub);
            margin-bottom: 40px;
            line-height: 1.8;
            font-size: 16px;
        }
        .error-actions {
            display: flex;
            justify-content: center;
            gap: 20px;
        }
    </style>
</head>
<body>
<%@ include file="header.jsp" %>

<div class="container">
    <div class="error-container">
        <div class="error-icon">😕</div>
        <div class="error-title">抱歉，系统处理出现异常</div>
        <div class="error-msg">
            您访问的页面暂时无法处理您的请求。<br>
            可能是由于网络波动或系统繁忙导致的。<br>
            请尝试重新加载或联系管理员。
        </div>
        
        <div class="error-actions">
            <a href="javascript:location.reload()" class="btn btn-primary">重新加载</a>
            <a href="news" class="btn btn-outline">返回首页</a>
        </div>
        
        <%-- 开发模式下可以显示详细错误，生产环境建议隐藏 --%>
        <div style="text-align: left; background: #fdf6ec; padding: 15px; border-radius: 4px; color: #e6a23c; font-size: 12px; display: none; margin-top: 30px;">
            错误详情：<%= exception != null ? exception.getMessage() : "未知错误" %>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
