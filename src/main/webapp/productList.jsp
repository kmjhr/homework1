<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>产品中心 - 环球贸易</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        :root {
            --primary-color: #2563eb;
            --primary-dark: #1d4ed8;
            --secondary-color: #f59e0b;
            --success-color: #10b981;
            --danger-color: #ef4444;
            --bg-color: #f8fafc;
            --card-bg: #ffffff;
            --text-primary: #1f2937;
            --text-secondary: #6b7280;
            --border-color: #e5e7eb;
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }

        body {
            background: var(--bg-color);
            font-family: 'PingFang SC', 'Microsoft YaHei', sans-serif;
            margin: 0;
            padding-bottom: 50px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px 25px;
        }

        .page-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .page-title {
            font-size: 36px;
            color: var(--text-primary);
            font-weight: 700;
            margin-bottom: 10px;
        }

        .page-subtitle {
            color: var(--text-secondary);
            font-size: 16px;
        }

        /* 搜索区域 */
        .search-section {
            background: var(--card-bg);
            border-radius: 16px;
            padding: 25px;
            box-shadow: var(--shadow-md);
            margin-bottom: 25px;
        }

        .search-form {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }

        .search-group {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .search-label {
            font-size: 14px;
            color: var(--text-secondary);
            font-weight: 500;
        }

        .search-input {
            padding: 12px 16px;
            border: 1px solid var(--border-color);
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s;
            min-width: 180px;
        }

        .search-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color), #1d4ed8);
            color: white;
            box-shadow: var(--shadow-sm);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }

        .btn-secondary {
            background: var(--border-color);
            color: var(--text-primary);
        }

        .btn-secondary:hover {
            background: #d1d5db;
        }

        .btn-success {
            background: var(--success-color);
            color: white;
        }

        .btn-success:hover {
            background: #059669;
            transform: translateY(-2px);
        }

        .btn-warning {
            background: var(--secondary-color);
            color: white;
        }

        .btn-warning:hover {
            background: #d97706;
        }

        .btn-danger {
            background: var(--danger-color);
            color: white;
        }

        .btn-danger:hover {
            background: #dc2626;
        }

        /* 导入区域 */
        .import-section {
            background: linear-gradient(135deg, #e0f2fe 0%, #dbeafe 100%);
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 25px;
            border: 1px solid #bae6fd;
        }

        .import-title {
            color: #0369a1;
            font-weight: 600;
            margin-bottom: 15px;
        }

        /* 产品网格 */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 24px;
        }

        .product-card {
            background: var(--card-bg);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: var(--shadow-md);
            transition: all 0.4s;
            border: 1px solid var(--border-color);
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-color);
        }

        .product-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
            transition: transform 0.4s;
        }

        .product-card:hover .product-image {
            transform: scale(1.05);
        }

        .product-info {
            padding: 20px;
        }

        .product-name {
            font-size: 18px;
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 8px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .product-specs {
            font-size: 14px;
            color: var(--text-secondary);
            margin-bottom: 12px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .product-price-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .product-price {
            font-size: 24px;
            font-weight: 700;
            color: var(--danger-color);
        }

        .product-unit {
            font-size: 13px;
            color: var(--text-secondary);
            font-weight: normal;
            margin-left: 4px;
        }

        .latest-quote {
            font-size: 14px;
            color: var(--primary-color);
            background: rgba(37, 99, 235, 0.1);
            padding: 4px 10px;
            border-radius: 12px;
        }

        .product-actions {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .action-btn {
            flex: 1;
            min-width: calc(50% - 4px);
            padding: 10px;
            text-align: center;
            font-size: 13px;
            border-radius: 8px;
            text-decoration: none;
            transition: all 0.3s;
        }

        .action-btn-detail {
            background: rgba(37, 99, 235, 0.1);
            color: var(--primary-color);
        }

        .action-btn-detail:hover {
            background: var(--primary-color);
            color: white;
        }

        .action-btn-history {
            background: rgba(245, 158, 11, 0.1);
            color: var(--secondary-color);
        }

        .action-btn-history:hover {
            background: var(--secondary-color);
            color: white;
        }

        .action-btn-edit {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success-color);
        }

        .action-btn-edit:hover {
            background: var(--success-color);
            color: white;
        }

        .action-btn-delete {
            background: rgba(239, 68, 68, 0.1);
            color: var(--danger-color);
        }

        .action-btn-delete:hover {
            background: var(--danger-color);
            color: white;
        }

        /* 加载状态 */
        .loading {
            text-align: center;
            padding: 50px;
            color: var(--text-secondary);
        }

        .spinner {
            width: 40px;
            height: 40px;
            border: 4px solid var(--border-color);
            border-top-color: var(--primary-color);
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto 15px;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* 空状态 */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-secondary);
        }

        .empty-icon {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        /* 响应式 */
        @media (max-width: 768px) {
            .search-form {
                flex-direction: column;
                align-items: stretch;
            }

            .search-group {
                flex-direction: column;
                align-items: stretch;
            }

            .search-input {
                min-width: auto;
            }

            .product-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<%@ include file="header.jsp" %>

<div class="container">
    <div class="page-header">
        <h1 class="page-title">产品中心</h1>
        <p class="page-subtitle">浏览我们的产品系列，发现优质五金产品</p>
    </div>

    <!-- 搜索区域 -->
    <div class="search-section">
        <div class="search-form">
            <div class="search-group">
                <span class="search-label">关键词</span>
                <input type="text" id="keyword" class="search-input" placeholder="搜索产品名称或规格" value="${keyword}">
            </div>
            <div class="search-group">
                <span class="search-label">价格区间</span>
                <input type="number" id="minPrice" class="search-input" placeholder="最低价格" value="${minPrice}">
                <span style="color: #999;">-</span>
                <input type="number" id="maxPrice" class="search-input" placeholder="最高价格" value="${maxPrice}">
            </div>
            <button id="searchBtn" class="btn btn-primary">搜索</button>
            <button id="resetBtn" class="btn btn-secondary">重置</button>
        </div>
    </div>

    <!-- 员工操作区域 -->
    <c:if test="${loginRole == 'staff'}">
        <div class="import-section">
            <div class="import-title">📦 批量导入产品</div>
            <form action="productImport" method="post" enctype="multipart/form-data" style="display: flex; align-items: center; gap: 15px; flex-wrap: wrap;">
                <input type="file" name="file" accept=".xlsx, .xls" required style="padding: 8px; border: 1px solid var(--border-color); border-radius: 8px;">
                <button type="submit" class="btn btn-primary">导入 Excel</button>
                <a href="fileDownload?filename=product_template.xlsx" class="btn btn-warning">下载模板</a>
                <span style="font-size: 13px; color: var(--text-secondary);">(支持 .xlsx/.xls 格式)</span>
            </form>
            <a href="${pageContext.request.contextPath}/productAdd.jsp" class="btn btn-success" style="margin-top: 15px;">+ 添加产品</a>
        </div>
    </c:if>

    <!-- 产品列表 -->
    <div id="productContainer" class="product-grid">
        <!-- 初始加载 -->
        <c:forEach var="p" items="${list}">
            <div class="product-card">
                <img src="${p.img_path != null ? p.img_path : 'photo/one.jpg'}" 
                     alt="${p.pname}" class="product-image" 
                     onerror="this.src='photo/one.jpg'">
                <div class="product-info">
                    <div class="product-name">${p.pname}</div>
                    <div class="product-specs">${p.specs}</div>
                    <div class="product-price-row">
                        <span class="product-price">¥${p.price}<span class="product-unit">/${p.unit}</span></span>
                        <c:if test="${loginRole == 'staff' && p.latest_quote > 0}">
                            <span class="latest-quote">最新: ¥${p.latest_quote}</span>
                        </c:if>
                    </div>
                    <div class="product-actions">
                        <a href="productDetail?id=${p.id}" class="action-btn action-btn-detail">详情</a>
                        <c:if test="${loginRole == 'staff'}">
                            <a href="productHistory?productName=${p.pname}" class="action-btn action-btn-history">历史分析</a>
                            <a href="productEdit?id=${p.id}" class="action-btn action-btn-edit">编辑</a>
                            <a href="productDelete?id=${p.id}" class="action-btn action-btn-delete" onclick="return confirm('确定删除该产品？')">删除</a>
                        </c:if>
                    </div>
                </div>
            </div>
        </c:forEach>
        
        <!-- 空状态 -->
        <c:if test="${empty list}">
            <div class="empty-state" style="grid-column: 1/-1;">
                <div class="empty-icon">📭</div>
                <h3>暂无产品</h3>
                <p>还没有产品数据，快来添加吧！</p>
            </div>
        </c:if>
    </div>
</div>

<script>
    // AJAX搜索功能
    document.addEventListener('DOMContentLoaded', function() {
        const searchBtn = document.getElementById('searchBtn');
        const resetBtn = document.getElementById('resetBtn');
        const keywordInput = document.getElementById('keyword');
        const minPriceInput = document.getElementById('minPrice');
        const maxPriceInput = document.getElementById('maxPrice');
        const productContainer = document.getElementById('productContainer');

        searchBtn.addEventListener('click', performSearch);
        
        // 回车键搜索
        [keywordInput, minPriceInput, maxPriceInput].forEach(input => {
            input.addEventListener('keyup', function(e) {
                if (e.key === 'Enter') {
                    performSearch();
                }
            });
        });

        resetBtn.addEventListener('click', function() {
            keywordInput.value = '';
            minPriceInput.value = '';
            maxPriceInput.value = '';
            performSearch();
        });

        function performSearch() {
            const keyword = keywordInput.value.trim();
            const minPrice = minPriceInput.value.trim();
            const maxPrice = maxPriceInput.value.trim();

            // 显示加载状态
            productContainer.innerHTML = '<div class="loading"><div class="spinner"></div>加载中...</div>';

            // 发送AJAX请求
            const xhr = new XMLHttpRequest();
            xhr.open('GET', 'productSearch?keyword=' + encodeURIComponent(keyword) + 
                '&minPrice=' + encodeURIComponent(minPrice) + 
                '&maxPrice=' + encodeURIComponent(maxPrice), true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4 && xhr.status === 200) {
                    try {
                        const products = JSON.parse(xhr.responseText);
                        renderProducts(products);
                    } catch (e) {
                        productContainer.innerHTML = '<div class="empty-state" style="grid-column: 1/-1;"><div class="empty-icon">⚠️</div><h3>加载失败</h3><p>无法获取产品数据，请重试</p></div>';
                    }
                }
            };
            xhr.onerror = function() {
                productContainer.innerHTML = '<div class="empty-state" style="grid-column: 1/-1;"><div class="empty-icon">⚠️</div><h3>网络错误</h3><p>请检查网络连接后重试</p></div>';
            };
            xhr.send();
        }

        function renderProducts(products) {
            if (!products || products.length === 0) {
                productContainer.innerHTML = '<div class="empty-state" style="grid-column: 1/-1;"><div class="empty-icon">🔍</div><h3>未找到产品</h3><p>没有匹配的产品，请尝试其他搜索条件</p></div>';
                return;
            }

            let html = '';
            products.forEach(p => {
                const imgPath = p.img_path || 'photo/one.jpg';
                html += `
                    <div class="product-card">
                        <img src="${imgPath}" alt="${p.pname}" class="product-image" onerror="this.src='photo/one.jpg'">
                        <div class="product-info">
                            <div class="product-name">${p.pname}</div>
                            <div class="product-specs">${p.specs || '暂无规格'}</div>
                            <div class="product-price-row">
                                <span class="product-price">¥${p.price}<span class="product-unit">/${p.unit || '件'}</span></span>
                            </div>
                            <div class="product-actions">
                                <a href="productDetail?id=${p.id}" class="action-btn action-btn-detail">详情</a>
                                <c:if test="${loginRole == 'staff'}">
                                    <a href="productHistory?productName=${encodeURIComponent(p.pname)}" class="action-btn action-btn-history">历史分析</a>
                                    <a href="productEdit?id=${p.id}" class="action-btn action-btn-edit">编辑</a>
                                    <a href="productDelete?id=${p.id}" class="action-btn action-btn-delete" onclick="return confirm('确定删除该产品？')">删除</a>
                                </c:if>
                            </div>
                        </div>
                    </div>
                `;
            });
            productContainer.innerHTML = html;
        }
    });
</script>
</body>
</html>