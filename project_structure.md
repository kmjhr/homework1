```
homework3/ 
 ├── src/ 
 │   └── main/ 
 │       ├── java/ 
 │       │   └── com/ 
 │       │       └── zy/ 
 │       │           └── one/ 
 │       │               # =============== Model层（模型层）JavaBean类=============== 
 │       │               # 负责业务逻辑、数据处理、工具类 
 │       │               ├── DBUtil.java                    # 数据库连接工具类 
 │       │               ├── MD5Util.java                   # MD5加密工具类 
 │       │               └── Inquiry.java                    # 询价实体类（JavaBean） 
 │       │               # =============== Controller层（控制器层）Servlet类=============== 
 │       │               # 负责接收请求、调用Model、返回响应 
 │       │               # ===== 用户管理模块 ===== 
 │       │               ├── LoginServlet.java              # 登录处理 → login1.jsp 
 │       │               ├── RegisterServlet.java           # 注册处理 → register.jsp 
 │       │               └── CheckUsernameServlet.java      # AJAX用户名检测 → register.jsp 
 │       │               # ===== 产品管理模块 ===== 
 │       │               ├── ProductListServlet.java        # 产品列表 → productList.jsp 
 │       │               ├── ProductDetailServlet.java       # 产品详情 → productDetail.jsp 
 │       │               ├── ProductAddServlet.java          # 添加产品 → productAdd.jsp 
 │       │               ├── ProductEditServlet.java         # 编辑产品 → productEdit.jsp 
 │       │               ├── ProductDeleteServlet.java       # 删除产品 → productList.jsp 
 │       │               ├── ProductImportServlet.java       # 批量导入 → productList.jsp 
 │       │               ├── ProductHistoryServlet.java      # 历史分析 → productHistory.jsp 
 │       │               └── ProductOptionServlet.java       # 产品选项数据 → 各产品页面 
 │       │               # ===== 询价管理模块 ===== 
 │       │               ├── InquiryServlet.java             # 询价处理 → inquiry.jsp 
 │       │               ├── InquiryDetailServlet.java       # 询价详情 → inquiryDetail.jsp 
 │       │               ├── InquiryImportServlet.java       # 询价导入 → inquiry.jsp 
 │       │               └── UserCenterServlet.java         # 用户中心 → inquiry.jsp 
 │       │               # ===== 员工询价处理（报价）模块 ===== 
 │       │               ├── StaffInquiryListServlet.java    # 员工询价列表 → staffInquiryList.jsp 
 │       │               ├── StaffInquiryDetailServlet.java  # 询价详情处理 → staffInquiryDetail.jsp 
 │       │               ├── AcceptServlet.java              # 接受询价 → staffInquiryDetail.jsp 
 │       │               └── RejectServlet.java              # 拒绝询价 → staffInquiryDetail.jsp 
 │       │               # ===== 历史报价管理模块 ===== 
 │       │               ├── HistoryInquiryListServlet.java # 历史报价列表 → historyInquiryList.jsp 
 │       │               ├── HistoryInquiryDetailServlet.java# 历史报价详情 → historyInquiryDetail.jsp 
 │       │               ├── HistoryAddServlet.java          # 添加历史报价 → historyAdd.jsp 
 │       │               ├── HistoryDeleteServlet.java       # 删除历史报价 → historyInquiryList.jsp 
 │       │               ├── HistoryBatchDeleteServlet.java  # 批量删除 → historyInquiryList.jsp 
 │       │               └── HistoryBatchDownloadServlet.java# 批量下载 → 导出Excel 
 │       │               # ===== 其他功能 ===== 
 │       │               ├── CompanyPriceServlet.java        # 公司报价 → companyPrice.jsp 
 │       │               ├── NewsServlet.java                # 首页热门产品数据 → news.jsp 
 │       │               ├── NewsCrawler.java                # 新闻爬虫 → news.jsp 
 │       │               └── FileDownloadServlet.java        # 文件下载 → 通用下载接口 
 │       │               # =============== Filter层（过滤器层）=============== 
 │       │               # 负责请求预处理、权限控制、日志记录 
 │       │               ├── LoginFilter.java                # 登录权限过滤器（拦截未登录请求） 
 │       │               ├── EncodingFilter.java             # 字符编码过滤器（UTF-8） 
 │       │               └── LogFilter.java                  # 访问日志过滤器（记录请求） 
 │       │               # =============== Listener层（监听器层）=============== 
 │       │               # 负责监听容器事件、统计数据 
 │       │               ├── OnlineUserListener.java         # Session监听器（在线用户数） 
 │       │               ├── VisitCounterListener.java       # Application监听器（总访问量） 
 │       │               └── RequestCounterListener.java      # Request监听器（请求次数） 
 │       └── webapp/ 
 │           ├── WEB-INF/ 
 │           │   └── web.xml                    # Web应用配置（注解方式） 
 │           ├── css/ 
 │           │   └── common.css                  # 公共样式文件 
 │           ├── photo/                         # 产品图片目录 
 │           │   ├── one.jpg 
 │           │   ├── 六角螺栓.jpg 
 │           │   ├── 膨胀螺栓.jpg 
 │           │   ├── 平垫圈.jpg 
 │           │   └── ...（其他产品图片） 
 │           # =============== View层（视图层）=============== 
 │           # 负责页面展示、用户交互、数据渲染 
 │           ├── login1.jsp                     # 登录页面 
 │           ├── register.jsp                   # 注册页面（含AJAX用户名检测） 
 │           ├── logout.jsp                     # 退出登录 
 │           ├── index1.jsp                     # 爬虫启动页面 
 │           ├── news.jsp                       # 首页（新闻+热门产品） 
 │           ├── about.jsp                      # 关于我们 
 │           ├── error.jsp                      # 错误页面 
 │           ├── header.jsp                     # 公共头部（导航栏） 
 │           ├── footer.jsp                     # 公共底部 
 │           # 产品相关页面 
 │           ├── productList.jsp                # 产品中心首页 
 │           ├── productDetail.jsp              # 产品详情页 
 │           ├── productAdd.jsp                 # 添加产品页 
 │           ├── productEdit.jsp                # 编辑产品页 
 │           └── productHistory.jsp             # 产品历史分析页 
 │           # 询价相关页面 
 │           ├── inquiry.jsp                    # 用户询价中心 
 │           └── inquiryDetail.jsp              # 询价详情页  
 │           # 员工相关页面 
 │           ├── staffInquiryList.jsp           # 员工询价处理列表 
 │           └── staffInquiryDetail.jsp         # 员工询价详情处理页 
 │           # 历史报价相关页面 
 │           ├── historyInquiryList.jsp         # 历史报价库首页 
 │           ├── historyInquiryDetail.jsp       # 历史报价详情页 
 │           └── historyAdd.jsp                 # 添加历史报价页 
 │           # 其他页面 
 │           └── companyPrice.jsp               # 公司报价页 
 ├── pom.xml                                  # Maven依赖配置 
 └── mvnw / mvnw.cmd                          # Maven Wrapper（无需安装Maven即可构建） 
```


## MVC架构说明

### Model层（模型层）
| 文件 | 作用 |
|------|------|
| `Inquiry.java` | 询价实体类，封装询价数据 |
| `DBUtil.java` | 数据库连接工具，封装JDBC操作 |
| `MD5Util.java` | 加密工具，处理密码加密 |

### View层（视图层）
| 模块 | JSP文件 | 功能 |
|------|---------|------|
| 用户模块 | login1.jsp, register.jsp | 登录注册 |
| 产品模块 | productList.jsp, productDetail.jsp等 | 产品管理 |
| 询价模块 | inquiry.jsp, inquiryDetail.jsp | 用户询价 |
| 员工模块 | staffInquiryList.jsp等 | 员工处理 |
| 历史报价 | historyInquiryList.jsp等 | 历史记录 |

### Controller层（控制器层）
| 模块 | Servlet | 职责 |
|------|---------|------|
| 用户管理 | LoginServlet, RegisterServlet | 处理登录注册请求 |
| 产品管理 | ProductListServlet等 | 产品CRUD操作 |
| 询价管理 | InquiryServlet等 | 询价处理流程 |
| 员工处理 | StaffInquiryListServlet等 | 员工后台操作 |
| 历史报价 | HistoryInquiryListServlet等 | 历史数据管理 |

### 过滤器（Filter）
| 过滤器 | 作用 |
|--------|------|
| `EncodingFilter` | 统一UTF-8编码，解决中文乱码 |
| `LoginFilter` | 权限控制，拦截未登录请求 |
| `LogFilter` | 记录所有HTTP请求日志 |

### 监听器（Listener）
| 监听器 | 作用 |
|--------|------|
| `OnlineUserListener` | 统计在线用户数量 |
| `VisitCounterListener` | 统计网站总访问量 |
| `RequestCounterListener` | 统计请求次数 |