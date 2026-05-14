package com.zy.one;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

import java.io.IOException;
import java.util.*;

public class NewsCrawler extends HttpServlet {

    public static class News {
        private String title;
        private String link;

        public News(String title, String link) {
            // 核心优化：标题长度截断，超过30字自动加省略号
            if (title.length() > 30) {
                this.title = title.substring(0, 30) + "...";
            } else {
                this.title = title;
            }
            this.link = link;
        }

        public String getTitle() { return title; }
        public String getLink() { return link; }
    }

    public static List<News> fetchNews() {
        System.out.println("执行优化版爬虫...");

        List<News> newsList = new ArrayList<>();
        // 双重去重：同时存链接和标题，彻底杜绝重复
        Set<String> existingLinks = new HashSet<>();
        Set<String> existingTitles = new HashSet<>();

        // ================= 配置区 =================
        // 1. 爬取网站列表（优先用专业财经/贸易站，减少垃圾内容）
        List<String> crawlUrls = Arrays.asList(
                "https://finance.sina.com.cn/",
                "https://finance.qq.com/",
                "https://money.163.com/"
        );

        // 2. 贸易关键词（保留）
        List<String> tradeKeywords = Arrays.asList("贸易", "外贸", "进出口", "跨境", "关税", "全球贸易", "供应链", "经贸", "出口", "进口");

        // 3. 广告/无关关键词（过滤垃圾内容）
        List<String> adKeywords = Arrays.asList("登录", "注册", "游戏", "下载", "APP", "广告", "扫码", "会员", "充值", "视频", "直播");

        for (String url : crawlUrls) {
            try {
                Document doc = Jsoup.connect(url)
                        .userAgent("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36")
                        .timeout(8000)
                        .get();

                Elements links = doc.select("a[href]");

                for (Element link : links) {
                    String title = link.text().trim();
                    String href = link.absUrl("href");

                    // ---------- 多层过滤逻辑 ----------
                    // A. 基础过滤：标题长度在6-100字之间（过滤过短广告和过长正文）
                    if (title.length() < 6 || title.length() > 100) continue;

                    // B. 广告过滤
                    boolean isAd = false;
                    for (String adWord : adKeywords) {
                        if (title.contains(adWord)) {
                            isAd = true;
                            break;
                        }
                    }
                    if (isAd) continue;

                    // C. 贸易关键词过滤
                    boolean isTradeNews = false;
                    for (String keyword : tradeKeywords) {
                        if (title.contains(keyword)) {
                            isTradeNews = true;
                            break;
                        }
                    }
                    if (!isTradeNews) continue;

                    // D. 双重去重（链接+标题）
                    if (existingLinks.contains(href) || existingTitles.contains(title)) {
                        continue;
                    }
                    existingLinks.add(href);
                    existingTitles.add(title);

                    // 添加到列表（构造方法会自动截断标题）
                    newsList.add(new News(title, href));

                    // 控制总量
                    if (newsList.size() >= 20) {
                        break;
                    }
                }
            } catch (Exception e) {
                System.out.println("爬取失败(跳过)：" + url);
                e.printStackTrace();
            }
        }

        System.out.println("最终抓取有效新闻数：" + newsList.size());
        return newsList;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<News> newsList = fetchNews();

        request.setAttribute("newsList", newsList);
        request.getRequestDispatcher("news.jsp").forward(request, response);
    }
}