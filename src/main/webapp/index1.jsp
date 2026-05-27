<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8"%>
<html>
<head>
    <title>环球贸易系统 - 实时新闻</title>
    <style>
        .carousel {
            position: relative;
            width: 100%;
            max-width: 1200px;
            margin: 0 auto 30px auto;
            overflow: hidden;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .carousel-slides {
            display: flex;
            transition: transform 0.5s ease-in-out;
        }
        .carousel-slide {
            min-width: 100%;
            height: 400px;
        }
        .carousel-slide img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .carousel-dots {
            position: absolute;
            bottom: 15px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 10px;
        }
        .carousel-dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: rgba(255,255,255,0.5);
            cursor: pointer;
            border: none;
        }
        .carousel-dot.active {
            background: rgba(255,255,255,0.9);
        }
        .carousel-arrow {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            background: rgba(0,0,0,0.3);
            color: white;
            border: none;
            padding: 15px 12px;
            cursor: pointer;
            font-size: 18px;
            border-radius: 4px;
        }
        .carousel-arrow:hover {
            background: rgba(0,0,0,0.5);
        }
        .carousel-arrow.prev { left: 10px; }
        .carousel-arrow.next { right: 10px; }
    </style>
</head>
<body>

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

<div class="content">
    <h3>📰 实时抓取外部平台最新贸易新闻</h3>
    <br>
    <jsp:include page="/news" />
</div>

</body>
</html>