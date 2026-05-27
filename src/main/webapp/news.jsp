<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.zy.one.NewsCrawler" %>

<html>
<head>
    <title>首页</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        :root {
            --primary-color: #2563eb;
            --primary-dark: #1d4ed8;
            --secondary-color: #f59e0b;
            --accent-color: #8b5cf6;
            --success-color: #10b981;
            --danger-color: #ef4444;
            --bg-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --card-bg: #ffffff;
            --text-primary: #1f2937;
            --text-secondary: #6b7280;
            --border-color: #e5e7eb;
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --shadow-xl: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }

        body {
            background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
            min-height: 100vh;
            margin: 0;
            font-family: 'PingFang SC', 'Microsoft YaHei', sans-serif;
        }

        .carousel {
            position: relative;
            width: 100%;
            max-width: 1400px;
            margin: 30px auto 40px auto;
            overflow: hidden;
            border-radius: 16px;
            box-shadow: var(--shadow-xl);
        }
        .carousel-slides {
            display: flex;
            transition: transform 0.6s cubic-bezier(0.4, 0, 0.2, 1);
        }
        .carousel-slide {
            min-width: 100%;
            height: 450px;
        }
        .carousel-slide img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .carousel-dots {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 12px;
            background: rgba(0,0,0,0.5);
            padding: 8px 16px;
            border-radius: 20px;
        }
        .carousel-dot {
            width: 14px;
            height: 14px;
            border-radius: 50%;
            background: rgba(255,255,255,0.4);
            cursor: pointer;
            border: none;
            transition: all 0.3s;
        }
        .carousel-dot.active {
            background: #ffffff;
            transform: scale(1.2);
        }
        .carousel-arrow {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            background: rgba(255,255,255,0.9);
            color: var(--primary-color);
            border: none;
            padding: 18px 15px;
            cursor: pointer;
            font-size: 20px;
            border-radius: 50%;
            box-shadow: var(--shadow-md);
            transition: all 0.3s;
        }
        .carousel-arrow:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-50%) scale(1.1);
        }
        .carousel-arrow.prev { left: 20px; }
        .carousel-arrow.next { right: 20px; }

        .section {
            max-width: 1400px;
            margin: 40px auto;
            padding: 0 25px;
        }
        .section-title {
            font-size: 32px;
            color: var(--text-primary);
            text-align: center;
            margin-bottom: 40px;
            position: relative;
            font-weight: 700;
        }
        .section-title::after {
            content: '';
            display: block;
            width: 80px;
            height: 4px;
            background: var(--bg-gradient);
            margin: 15px auto 0;
            border-radius: 2px;
        }

        .about-content {
            background: var(--card-bg);
            border-radius: 20px;
            padding: 50px;
            text-align: center;
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
        }
        .about-content p {
            font-size: 17px;
            line-height: 2;
            color: var(--text-secondary);
            max-width: 1000px;
            margin: 0 auto;
            font-weight: 400;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            margin-top: 40px;
        }
        .stats-card {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--accent-color) 100%);
            border-radius: 16px;
            padding: 30px 25px;
            text-align: center;
            box-shadow: var(--shadow-lg);
            transition: transform 0.4s, box-shadow 0.4s;
            position: relative;
            overflow: hidden;
        }
        .stats-card::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 100%;
            height: 100%;
            background: rgba(255,255,255,0.1);
            transform: rotate(45deg);
        }
        .stats-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: var(--shadow-xl);
        }
        .stats-number {
            font-size: 40px;
            font-weight: 800;
            color: #ffffff;
            position: relative;
            z-index: 1;
        }
        .stats-label {
            font-size: 15px;
            color: rgba(255,255,255,0.9);
            margin-top: 8px;
            position: relative;
            z-index: 1;
        }

        .advantages-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            margin-top: 40px;
        }
        .advantage-card {
            background: var(--card-bg);
            border-radius: 16px;
            padding: 35px 25px;
            text-align: center;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border-color);
            transition: transform 0.4s, box-shadow 0.4s;
        }
        .advantage-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-xl);
            border-color: var(--primary-color);
        }
        .advantage-icon {
            font-size: 50px;
            margin-bottom: 18px;
        }
        .advantage-title {
            font-size: 18px;
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 10px;
        }
        .advantage-desc {
            font-size: 14px;
            color: var(--text-secondary);
            line-height: 1.6;
        }

        .product-container {
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
            border-radius: 24px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.9);
            padding: 30px;
            margin-top: 20px;
        }

        .category-nav {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 30px;
            padding-bottom: 25px;
            border-bottom: 2px solid #e2e8f0;
        }
        .category-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 14px 28px;
            background: linear-gradient(145deg, #ffffff 0%, #f1f5f9 100%);
            border-radius: 14px;
            text-decoration: none;
            color: var(--text-primary);
            font-size: 15px;
            font-weight: 600;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06), inset 0 1px 0 rgba(255, 255, 255, 0.8);
            border: 2px solid transparent;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            min-width: 130px;
            position: relative;
            overflow: hidden;
        }
        .category-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.4), transparent);
            transition: left 0.5s;
        }
        .category-btn:hover::before {
            left: 100%;
        }
        .category-btn:hover {
            background: linear-gradient(135deg, var(--primary-color) 0%, #3b82f6 100%);
            color: white;
            transform: translateY(-4px) scale(1.02);
            box-shadow: 0 8px 25px rgba(37, 99, 235, 0.35);
            border-color: rgba(255, 255, 255, 0.3);
        }
        .category-btn .icon {
            font-size: 22px;
            transition: transform 0.3s;
        }
        .category-btn:hover .icon {
            transform: scale(1.2);
        }

        .product-section {
            padding-top: 20px;
        }
        .product-section-title {
            font-size: 22px;
            font-weight: 700;
            color: var(--text-primary);
            text-align: center;
            margin-bottom: 25px;
            position: relative;
        }
        .product-section-title::after {
            content: '';
            position: absolute;
            bottom: -8px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: var(--bg-gradient);
            border-radius: 2px;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
        }
        .product-card {
            background: var(--card-bg);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: var(--shadow-md);
            transition: transform 0.4s, box-shadow 0.4s;
            border: 1px solid var(--border-color);
        }
        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-xl);
            border-color: var(--primary-color);
        }
        .product-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            transition: transform 0.4s;
        }
        .product-card:hover img {
            transform: scale(1.05);
        }
        .product-info {
            padding: 20px;
        }
        .product-name {
            font-size: 17px;
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 10px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .product-price {
            color: var(--danger-color);
            font-size: 22px;
            font-weight: 700;
        }
        .product-price small {
            font-size: 13px;
            color: var(--text-secondary);
            font-weight: normal;
            margin-left: 4px;
        }
        .product-spec {
            font-size: 13px;
            color: var(--text-secondary);
            margin-top: 8px;
            padding-top: 10px;
            border-top: 1px dashed var(--border-color);
        }

        .contact-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }
        .contact-card {
            background: var(--card-bg);
            border-radius: 16px;
            padding: 40px 30px;
            text-align: center;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border-color);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .contact-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-color);
        }
        .contact-icon {
            font-size: 50px;
            margin-bottom: 20px;
            color: var(--primary-color);
        }
        .contact-title {
            font-size: 19px;
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 12px;
        }
        .contact-text {
            font-size: 15px;
            color: var(--text-secondary);
            line-height: 1.8;
        }
        .contact-btn {
            display: inline-block;
            background: var(--bg-gradient);
            color: white;
            padding: 14px 40px;
            border-radius: 30px;
            text-decoration: none;
            margin-top: 20px;
            transition: transform 0.3s, box-shadow 0.3s;
            font-weight: 500;
            box-shadow: var(--shadow-md);
        }
        .contact-btn:hover {
            transform: translateY(-3px);
            box-shadow: var(--shadow-lg);
        }

        .news-section {
            max-width: 1400px;
            margin: 40px auto;
            padding: 0 25px;
        }
        .news-list {
            list-style: none;
            padding: 0;
        }
        .news-list li {
            padding: 14px 0;
            border-bottom: 1px solid var(--border-color);
            transition: background 0.2s;
        }
        .news-list li:hover {
            background: rgba(37, 99, 235, 0.03);
            padding-left: 10px;
        }
        .news-list li:last-child {
            border-bottom: none;
        }
        .news-list a {
            color: var(--text-primary);
            text-decoration: none;
            font-size: 15px;
            transition: color 0.3s;
            display: flex;
            align-items: center;
        }
        .news-list a::before {
            content: '▶';
            color: var(--primary-color);
            margin-right: 10px;
            font-size: 12px;
            opacity: 0;
            transition: opacity 0.3s;
        }
        .news-list li:hover a::before {
            opacity: 1;
        }
        .news-list a:hover {
            color: var(--primary-color);
        }

        .news-category {
            background: var(--card-bg);
            padding: 25px;
            border-radius: 16px;
            box-shadow: var(--shadow-md);
            transition: transform 0.4s, box-shadow 0.4s;
            border: 1px solid var(--border-color);
        }

        .news-category:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-xl);
            border-color: var(--primary-color);
        }

        .news-category h3 {
            color: var(--primary-color);
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 18px;
            padding-bottom: 12px;
            border-bottom: 3px solid;
            border-image: var(--bg-gradient) 1;
        }

        .news-category .news-list {
            padding-left: 0;
        }

        .news-category .news-list li {
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px dashed var(--border-color);
        }

        .news-category .news-list li:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }

        .world-map-section {
            background: linear-gradient(135deg, #1e3a5f 0%, #0f172a 100%);
            border-radius: 24px;
            padding: 60px 40px;
            margin-top: 40px;
            position: relative;
            overflow: hidden;
        }
        .world-map-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.03'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
        }
        .world-map-container {
            position: relative;
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            height: 450px;
        }
        .world-map {
            position: absolute;
            width: 100%;
            height: 100%;
            background: url("photo/world.jpg") no-repeat center center;
            background-size: contain;
            opacity: 0.75;
        }
        .map-dot {
            position: absolute;
            width: 12px;
            height: 12px;
            background: #ef4444;
            border-radius: 50%;
            border: 3px solid #ffffff;
            box-shadow: 0 0 15px rgba(239, 68, 68, 0.6);
            animation: pulse 2s infinite;
        }
        .map-dot.china {
            left: 58%;
            top: 45%;
            width: 16px;
            height: 16px;
            background: #22c55e;
            box-shadow: 0 0 25px rgba(34, 197, 94, 0.8);
        }
        .map-line {
            position: absolute;
            stroke-dasharray: 5,5;
            stroke: rgba(34, 197, 94, 0.5);
            stroke-width: 2;
            fill: none;
        }
        .map-label {
            position: absolute;
            font-size: 12px;
            color: rgba(255,255,255,0.8);
            white-space: nowrap;
            margin-left: 15px;
            margin-top: 2px;
        }
        @keyframes pulse {
            0%, 100% { transform: scale(1); opacity: 1; }
            50% { transform: scale(1.3); opacity: 0.7; }
        }
        .world-map-title {
            text-align: center;
            color: #ffffff;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
            position: relative;
            z-index: 1;
        }
        .world-map-subtitle {
            text-align: center;
            color: rgba(255,255,255,0.7);
            font-size: 14px;
            margin-bottom: 30px;
            position: relative;
            z-index: 1;
        }
        .map-stats {
            display: flex;
            justify-content: center;
            gap: 40px;
            margin-top: 30px;
            position: relative;
            z-index: 1;
        }
        .map-stat-item {
            text-align: center;
        }
        .map-stat-number {
            font-size: 28px;
            font-weight: 700;
            color: #22c55e;
        }
        .map-stat-label {
            font-size: 13px;
            color: rgba(255,255,255,0.7);
            margin-top: 5px;
        }
            line-height: 1.6;
            color: var(--text-secondary);
        }
        .news-category .news-list a:hover {
            color: var(--primary-color);
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="carousel">
    <div class="carousel-slides" id="carouselSlides">
        <div class="carousel-slide"><img src="photo/a.jpg" alt="轮播图1"></div>
        <div class="carousel-slide"><img src="photo/b.jpg" alt="轮播图2"></div>
        <div class="carousel-slide"><img src="photo/c.jpg" alt="轮播图3"></div>
        <div class="carousel-slide"><img src="photo/d.jpg" alt="轮播图4"></div>
    </div>
    <button class="carousel-arrow prev" onclick="moveSlide(-1)">&#10094;</button>
    <button class="carousel-arrow next" onclick="moveSlide(1)">&#10095;</button>
    <div class="carousel-dots" id="carouselDots">
        <button class="carousel-dot active" onclick="goToSlide(0)"></button>
        <button class="carousel-dot" onclick="goToSlide(1)"></button>
        <button class="carousel-dot" onclick="goToSlide(2)"></button>
        <button class="carousel-dot" onclick="goToSlide(3)"></button>
    </div>
</div>

<script>
    let currentIndex = 0;
    const slides = document.getElementById('carouselSlides');
    const dots = document.getElementById('carouselDots').children;
    const totalSlides = 4;
    let autoSlideInterval;

    function updateSlide() {
        slides.style.transform = 'translateX(-' + (currentIndex * 100) + '%)';
        for (let i = 0; i < dots.length; i++) {
            dots[i].classList.remove('active');
        }
        dots[currentIndex].classList.add('active');
    }

    function moveSlide(direction) {
        currentIndex = (currentIndex + direction + totalSlides) % totalSlides;
        updateSlide();
        resetAutoSlide();
    }

    function goToSlide(index) {
        currentIndex = index;
        updateSlide();
        resetAutoSlide();
    }

    function startAutoSlide() {
        autoSlideInterval = setInterval(function() {
            moveSlide(1);
        }, 3000);
    }

    function resetAutoSlide() {
        clearInterval(autoSlideInterval);
        startAutoSlide();
    }

    startAutoSlide();
</script>

<section class="section">
    <h2 class="section-title">公司简介</h2>
    <div class="about-content">
        <p>环球贸易有限公司成立于2010年，是一家专注全球进出口贸易服务的综合性企业。我们致力于为客户提供优质的五金贸易服务，产品涵盖螺栓、螺母、垫圈、工具等多个品类。凭借多年的行业经验和诚信经营，客户遍布全球50+国家和地区。</p>
        <div class="stats-grid">
            <div class="stats-card">
                <div class="stats-number">12,580+</div>
                <div class="stats-label">已完成交易量</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">3,200+</div>
                <div class="stats-label">累计服务客户数</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">580+</div>
                <div class="stats-label">产品种类数</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">16</div>
                <div class="stats-label">公司成立年数</div>
            </div>
        </div>
    </div>
</section>

<section class="section">
    <h2 class="section-title">我们的优势</h2>
    <div class="advantages-grid">
        <div class="advantage-card">
            <div class="advantage-icon">🌍</div>
            <div class="advantage-title">全球供应链</div>
            <div class="advantage-desc">50+国家和地区<br>稳定供应网络</div>
        </div>
        <div class="advantage-card">
            <div class="advantage-icon">👔</div>
            <div class="advantage-title">专业团队</div>
            <div class="advantage-desc">10年+行业经验<br>资深贸易专家</div>
        </div>
        <div class="advantage-card">
            <div class="advantage-icon">✅</div>
            <div class="advantage-title">质量认证</div>
            <div class="advantage-desc">ISO9001认证<br>严格质检体系</div>
        </div>
        <div class="advantage-card">
            <div class="advantage-icon">⚡</div>
            <div class="advantage-title">快速响应</div>
            <div class="advantage-desc">24小时在线<br>即时报价回复</div>
        </div>
    </div>
</section>

<section class="section">
    <div class="world-map-section">
        <h2 class="world-map-title">全球客户网络</h2>
        <p class="world-map-subtitle">业务遍布全球50+国家和地区</p>
        
        <div class="world-map-container">
            <div class="world-map"></div>
        </div>
        
        <div class="map-stats">
            <div class="map-stat-item">
                <div class="map-stat-number">50+</div>
                <div class="map-stat-label">覆盖国家</div>
            </div>
            <div class="map-stat-item">
                <div class="map-stat-number">3,200+</div>
                <div class="map-stat-label">全球客户</div>
            </div>
            <div class="map-stat-item">
                <div class="map-stat-number">12,580+</div>
                <div class="map-stat-label">完成交易</div>
            </div>
        </div>
    </div>
</section>

<section class="section">
    <h2 class="section-title">产品中心</h2>
    <div class="product-container">
        <div class="category-nav">
            <a href="productList?category=bolt" class="category-btn">
                <span class="icon">🔩</span>
                <span>螺栓类</span>
            </a>
            <a href="productList?category=nut" class="category-btn">
                <span class="icon">🔧</span>
                <span>螺母类</span>
            </a>
            <a href="productList?category=washer" class="category-btn">
                <span class="icon">💿</span>
                <span>垫圈类</span>
            </a>
            <a href="productList?category=tool" class="category-btn">
                <span class="icon">🛠️</span>
                <span>工具类</span>
            </a>
            <a href="productList?category=all" class="category-btn">
                <span class="icon">📦</span>
                <span>全部产品</span>
            </a>
        </div>

        <div class="product-section">
            <h3 class="product-section-title">热门产品</h3>
            <div class="product-grid">
                <%
                    List<Map<String, Object>> productList = (List<Map<String, Object>>) request.getAttribute("productList");
                    if (productList != null && !productList.isEmpty()) {
                        for (Map<String, Object> product : productList) {
                            String imgPath = (String) product.get("img_path");
                            if (imgPath == null || imgPath.isEmpty()) {
                                imgPath = "photo/one.jpg";
                            }
                %>
                <a href="productDetail?id=<%= product.get("id") %>" style="text-decoration: none; color: inherit;">
                    <div class="product-card">
                        <img src="<%= imgPath %>" alt="<%= product.get("pname") %>" onerror="this.src='photo/one.jpg'">
                        <div class="product-info">
                            <div class="product-name"><%= product.get("pname") %></div>
                            <div class="product-price">¥<%= String.format("%.2f", product.get("price")) %></div>
                            <div class="product-spec"><%= product.get("specs") != null ? product.get("specs") : "" %></div>
                        </div>
                    </div>
                </a>
                <%
                        }
                    } else {
                %>
                <div style="grid-column: 1/-1; text-align: center; padding: 40px; color: #999;">
                    暂无产品数据
                </div>
                <%
                    }
                %>
            </div>
        </div>
    </div>
</section>

<section class="news-section">
    <h2 class="section-title">行业资讯</h2>

    <div class="news-category" style="grid-column: 1/-1;">
        <h3>最新行业新闻</h3>
        <ul class="news-list">
            <%
                List<NewsCrawler.News> list = (List<NewsCrawler.News>) request.getAttribute("newsList");
                if (list != null && !list.isEmpty()) {
                    for (NewsCrawler.News news : list) {
            %>
            <li>
                <a href="<%=news.getLink()%>" target="_blank">
                    <%=news.getTitle()%>
                </a>
            </li>
            <%
                    }
                } else {
            %>
            <li style="color: #999;">暂无新闻</li>
            <%
                }
            %>
        </ul>
    </div>
</section>

<section class="section">
    <h2 class="section-title">联系我们</h2>
    <div class="contact-grid">
        <div class="contact-card">
            <div class="contact-icon">📍</div>
            <div class="contact-title">公司地址</div>
            <div class="contact-text">中山市坦洲镇南坦路180号</div>
        </div>
        <div class="contact-card">
            <div class="contact-icon">📞</div>
            <div class="contact-title">联系电话</div>
            <div class="contact-text">15818959903</div>
        </div>
        <div class="contact-card">
            <div class="contact-icon">✉️</div>
            <div class="contact-title">电子邮箱</div>
            <div class="contact-text">1816986856@qq.com</div>
        </div>
    </div>
    <div style="text-align: center; margin-top: 30px;">
        <a href="#" class="contact-btn" onclick="alert('客服热线：15818959903'); return false;">在线客服</a>
    </div>
</section>

<%@ include file="footer.jsp" %>
</body>
</html>
