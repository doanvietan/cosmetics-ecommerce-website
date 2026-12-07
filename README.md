<div align="center">

# TheFace Cosmetics — AI-Powered Cosmetics E-Commerce

**Website Thương mại Điện tử Mỹ phẩm tích hợp Trợ lý AI Da liễu (Gemini), Hệ thống Gợi ý Sản phẩm Cá nhân hóa (Hybrid Recommendation) và Thanh toán Chuyển khoản VietQR Tự động (SePay Webhook)**

[![Java](https://img.shields.io/badge/Java-17-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://adoptium.net/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.3.5-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)](https://spring.io/projects/spring-boot)
[![MySQL](https://img.shields.io/badge/MySQL%20%2F%20MariaDB-cosmetics__db-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Gemini AI](https://img.shields.io/badge/Google%20Gemini-2.5%20Flash-4285F4?style=for-the-badge&logo=googlegemini&logoColor=white)](https://ai.google.dev/)
[![VietQR](https://img.shields.io/badge/Payment-VietQR%20%2B%20SePay-E91E63?style=for-the-badge)](https://vietqr.io/)

</div>

---

## Mục lục

- [1. Giới thiệu](#1-giới-thiệu)
- [2. Tính năng nổi bật](#2-tính-năng-nổi-bật)
- [3. Kiến trúc hệ thống](#3-kiến-trúc-hệ-thống)
- [4. Công nghệ sử dụng](#4-công-nghệ-sử-dụng)
- [5. Cấu trúc thư mục](#5-cấu-trúc-thư-mục)
- [6. Cơ sở dữ liệu](#6-cơ-sở-dữ-liệu)
- [7. Danh sách API chính](#7-danh-sách-api-chính)
- [8. Hướng dẫn cài đặt & chạy dự án](#8-hướng-dẫn-cài-đặt--chạy-dự-án)
- [9. Hình ảnh giao diện](#9-hình-ảnh-giao-diện)
- [10. Tác giả](#10-tác-giả)

---

## 1. Giới thiệu

**TheFace Cosmetics** là nền tảng bán lẻ mỹ phẩm trực tuyến xây dựng trên **Java 17 & Spring Boot 3.3.5**, tập trung vào trải nghiệm mua sắm mượt mà không tải lại trang (AJAX) và ứng dụng **Trí tuệ nhân tạo (AI)** để giải quyết bài toán chọn mỹ phẩm phù hợp với từng làn da:

- Thu thập **Hồ sơ làn da cá nhân** (loại da, vấn đề da, độ tuổi, ngân sách, thành phần dị ứng, tiêu chí ưu tiên).
- Tự động **gợi ý sản phẩm cá nhân hóa** bằng thuật toán lai giữa **Content-Based Filtering** và **Collaborative Filtering**.
- Tích hợp **Trợ lý tư vấn mỹ phẩm AI (Google Gemini)** dạng cửa sổ nổi có thể kéo thả di chuyển, phóng to/thu nhỏ tự do và hiển thị trực tiếp thẻ sản phẩm gợi ý.
- Hỗ trợ thanh toán **COD** và **Chuyển khoản ngân hàng VietQR động** có đối soát tự động qua **SePay / Casso Webhook**.

---

## 2. Tính năng nổi bật

### Mua sắm & Trải nghiệm người dùng
- **Đăng nhập / Đăng ký chuẩn bảo mật**: Validation đầy đủ phía client & server, thanh đo độ mạnh mật khẩu, mã hóa mật khẩu bằng **BCrypt (`BCryptPasswordEncoder`)**, hỗ trợ đăng nhập bằng Tên tài khoản, Email hoặc SĐT.
- **Chi tiết sản phẩm & Đánh giá AJAX**: Hiển thị chính xác điểm sao trung bình thập phân (hỗ trợ đầy sao / nửa sao / sao rỗng), gửi đánh giá tức thì không tải lại trang và tự động đồng bộ điểm trung bình.
- **Giỏ hàng & Yêu thích real-time**: Tăng/giảm số lượng, xóa sản phẩm và lưu danh sách yêu thích bằng AJAX; badge số lượng trên icon giỏ hàng ở thanh điều hướng cập nhật tức thì trên mọi trang.
- **Quản lý đơn hàng**: Sắp xếp đơn hàng gần nhất lên đầu, theo dõi trạng thái trực quan và hỗ trợ thanh toán lại bằng mã QR cho các đơn đang chờ thanh toán.

### AI Tư vấn Da liễu & Gợi ý Sản phẩm
- **Hồ sơ làn da tối giản (`/skin-profile`)**: Giao diện chọn nhanh 4 mục (Loại da, Vấn đề da, Độ tuổi & Ngân sách, Thành phần dị ứng & Ưu tiên) giúp AI loại trừ các hoạt chất gây kích ứng.
- **Chatbot Tư vấn AI (Gemini 2.5 Flash)**:
  - Trả về JSON cấu trúc chuẩn kèm danh sách thẻ sản phẩm trong kho có thể bấm xem ngay.
  - Cơ chế tự động chuyển đổi **model dự phòng (fallback)** khi model chính quá tải.
  - Khung chat nổi hỗ trợ **kéo thả di chuyển**, **phóng to / thu nhỏ** bằng nút bấm hoặc kéo 8 cạnh/góc, tự động lưu lịch sử hội thoại theo từng tài khoản.
- **Hybrid Recommendation Engine**: Kết hợp lọc theo nội dung (`ContentBasedEngine`), lọc cộng tác (`CollaborativeEngine`) và theo dõi hành vi xem sản phẩm bất đồng bộ (`UserBehaviorInterceptor`).

### Thanh toán Chuyển khoản VietQR + Webhook
- **Mã VietQR động (Napas 247)**: Tự động điền sẵn ngân hàng, số tài khoản, số tiền chính xác và nội dung chuyển khoản `THEFACE<orderId>`.
- **Đối soát tự động qua Webhook**: Nhận thông báo biến động số dư từ **SePay / Casso**, xác thực API Key, kiểm tra số tiền và tự động chuyển đơn hàng sang trạng thái `processing` + ghi nhận bảng `payments`.
- **Cập nhật trạng thái real-time**: Trang thanh toán tự động polling mỗi 3 giây và chuyển ngay sang màn hình thành công khi nhận tiền; kèm chế độ **giả lập thanh toán trên localhost** phục vụ demo.

### Trang Quản trị (Admin Dashboard)
- Thống kê tổng quan doanh thu, đơn hàng, sản phẩm và khách hàng.
- Quản lý CRUD đầy đủ: Sản phẩm, Danh mục, Người dùng và cập nhật trạng thái Đơn hàng.
- Bảo vệ toàn bộ tuyến quản trị qua `AdminAuthInterceptor`.

---

## 3. Kiến trúc hệ thống

```mermaid
flowchart LR
    User["Người dùng / Trình duyệt<br/>(JSP + Bootstrap + AJAX)"] --> Controller["Spring MVC & REST Controllers<br/>(Web / Admin / API)"]
    Controller --> Interceptors["Auth & Behavior Interceptors"]
    Controller --> Services["Service Layer<br/>(AI Chatbot, Hybrid Engine, VietQR Payment)"]
    Services --> DAO["DAO Layer + HikariCP"]
    DAO --> MySQL[("MySQL / MariaDB<br/>cosmetics_db")]
    Services --> Gemini["Google Gemini REST API"]
    Services --> VietQR["VietQR.io Image API"]
    SePay["SePay / Casso Webhook"] -->|POST /api/payment/webhook/sepay| Controller
```

---

## 4. Công nghệ sử dụng

| Tầng | Công nghệ |
|---|---|
| **Ngôn ngữ & Framework** | Java 17, Spring Boot 3.3.5 (Spring Web MVC, Spring JDBC, Embedded Tomcat 10) |
| **Giao diện (Frontend)** | JSP, Jakarta JSTL 3.0, HTML5, CSS3, Bootstrap, FontAwesome, Vanilla JS / AJAX |
| **Cơ sở dữ liệu** | MySQL / MariaDB (`cosmetics_db`), HikariCP Connection Pool |
| **Bảo mật** | Spring Security Crypto (`BCryptPasswordEncoder`), Session Interceptors (`AdminAuth`, `UserAuth`) |
| **AI & Gợi ý** | Google Gemini REST API (`gemini-2.5-flash`), Apache HttpClient 5, Gson, Hybrid Engine |
| **Thanh toán** | VietQR API (Napas 247), SePay / Casso Webhook |
| **Build & Test** | Apache Maven 3.9+, JUnit 5 |

---

## 5. Cấu trúc thư mục

```text
cosmetics-ecommerce-website/
├── database/
│   ├── cosmetics_db.sql                       # Full schema (14 bảng) + dữ liệu mẫu hoàn chỉnh
│   └── seed_more_data_cosmetics_db.sql        # Script bổ sung người dùng, sản phẩm & đánh giá
├── screenshots/                               # Ảnh chụp màn hình giao diện
├── src/
│   ├── main/
│   │   ├── java/com/javaweb/
│   │   │   ├── TheFaceApplication.java        # Điểm khởi chạy Spring Boot
│   │   │   ├── config/                        # WebMvcConfig, GlobalModelAdvice (Cart badge)
│   │   │   ├── controller/
│   │   │   │   ├── admin/                     # Dashboard, Product, Category, Order, User CRUD
│   │   │   │   ├── api/                       # AIChatbotController, AIRecommendationController, PaymentWebhookController
│   │   │   │   └── web/                       # Home, Login, Register, SingleProduct, Cart, Checkout, Payment, Order, Wishlist, SkinProfile
│   │   │   ├── dao/                           # Interface & triển khai JDBC DAO (impl/)
│   │   │   ├── dto/                           # ChatRequestDTO, ChatResponseDTO, ProductInCartDTO, RecommendationDTO
│   │   │   ├── interceptor/                   # AdminAuthInterceptor, UserAuthInterceptor, UserBehaviorInterceptor
│   │   │   ├── model/                         # 14 Entity Models tương ứng CSDL
│   │   │   ├── service/
│   │   │   │   ├── ai/                        # ChatbotService, GeminiApiService, PromptBuilder
│   │   │   │   ├── behavior/                  # UserBehaviorService
│   │   │   │   ├── payment/                   # BankPaymentService (VietQR + SePay Webhook)
│   │   │   │   └── recommendation/            # ContentBasedEngine, CollaborativeEngine, HybridEngine, RecommendationService
│   │   │   └── util/                          # PasswordUtil (BCrypt), ConfigUtil, JsonUtil
│   │   ├── resources/
│   │   │   ├── application.properties         # Cấu hình Spring Boot, MySQL, Gemini, VietQR
│   │   │   ├── application.properties.example # File mẫu cấu hình Spring Boot
│   │   │   ├── config.properties              # Cấu hình AI & Recommendation Engine
│   │   │   └── config.properties.example      # File mẫu cấu hình AI
│   │   └── webapp/
│   │       ├── WEB-INF/web.xml
│   │       ├── common/                        # header, footer, taglib, chatwidget (web & admin)
│   │       ├── template/                      # CSS, JS, Fonts, hình ảnh sản phẩm (.webp)
│   │       └── views/
│   │           ├── admin/                     # 8 trang quản trị JSP
│   │           └── web/                       # 9 trang khách hàng JSP (home, cart, checkout, payment-bank, skin-profile...)
│   └── test/
│       └── java/com/javaweb/util/
│           └── PasswordUtilTest.java          # Unit test kiểm thử mã hóa BCrypt
├── .gitignore
├── pom.xml
└── README.md
```

---

## 6. Cơ sở dữ liệu

Tên cơ sở dữ liệu: **`cosmetics_db`** (gồm **14 bảng**, dữ liệu mẫu sẵn có **40 sản phẩm**, **23 người dùng**, **21 hồ sơ da**, **175 đánh giá**):

| Nhóm | Bảng dữ liệu |
|---|---|
| **Cốt lõi thương mại điện tử** | `users`, `categories`, `products`, `carts`, `orders`, `order_items`, `payments`, `reviews`, `wishlists` |
| **AI & Cá nhân hóa** | `skin_profiles`, `product_attributes`, `user_behaviors`, `recommendations_log`, `ai_chat_history` |

---

## 7. Danh sách API chính

| Method | Endpoint | Mô tả |
|---|---|---|
| `GET` | `/java-web/api/chatbot` | Tải lịch sử hội thoại AI của người dùng hiện tại |
| `POST` | `/java-web/api/chatbot` | Gửi câu hỏi tư vấn da liễu tới Gemini AI và nhận sản phẩm gợi ý |
| `GET` | `/java-web/api/recommendations` | Lấy danh sách gợi ý sản phẩm theo Hybrid / Content-Based Engine |
| `GET` | `/java-web/api/payment/status?orderId={id}` | Polling kiểm tra trạng thái thanh toán của đơn hàng |
| `POST` | `/java-web/api/payment/webhook/sepay` | Webhook nhận biến động số dư từ SePay / Casso để tự động xác nhận đơn |
| `POST` | `/java-web/api/payment/simulate` | Giả lập xác nhận chuyển khoản trên localhost (khi `payment.demo.enabled=true`) |

---

## 8. Hướng dẫn cài đặt & chạy dự án

### Yêu cầu môi trường
- **JDK 17** trở lên
- **Apache Maven 3.8+**
- **MySQL 8.0** hoặc **MariaDB** (XAMPP)

### Bước 1: Clone dự án
```bash
git clone https://github.com/doanvietan/cosmetics-ecommerce-website.git
cd cosmetics-ecommerce-website
```

### Bước 2: Khởi tạo cơ sở dữ liệu
Tạo và import tệp SQL hoàn chỉnh có sẵn trong thư mục `database/`:
```bash
mysql -u root -p < database/cosmetics_db.sql
```
*(Hoặc mở **phpMyAdmin** -> chọn tab **Import** -> tải tệp `database/cosmetics_db.sql` lên).*

### Bước 3: Cấu hình ứng dụng
Sao chép từ tệp mẫu nếu chưa có và cập nhật thông tin kết nối trong `src/main/resources/application.properties` & `src/main/resources/config.properties`:
- Thông tin MySQL (`spring.datasource.url`, `username`, `password`).
- Khóa **Google Gemini API** (`gemini.api.key` hoặc đặt biến môi trường `GEMINI_API_KEY`).
- Thông tin ngân hàng **VietQR & SePay Webhook** (`payment.bank.*`, `payment.webhook.api-key`).

### Bước 4: Chạy ứng dụng
```bash
mvn spring-boot:run
```
Hoặc mở dự án bằng **IntelliJ IDEA**, mở tệp `TheFaceApplication.java` và chọn **Run**.

Truy cập trình duyệt tại:
- **Trang khách hàng:** `http://localhost:8080/java-web/home`
- **Trang quản trị:** `http://localhost:8080/java-web/admin-dashboard`

### Tài khoản mẫu để trải nghiệm
| Vai trò | Tên đăng nhập | Mật khẩu | Ghi chú |
|---|---|---|---|
| **Khách hàng (BCrypt)** | `khanh_vy` | `123456` | Có sẵn hồ sơ da dầu, phù hợp test AI & mua hàng |
| **Khách hàng** | `vietan` | `1234` | Có sẵn lịch sử đơn hàng & giỏ hàng mẫu |
| **Quản trị viên** | `admin` | *(theo DB)* | Truy cập toàn bộ chức năng Admin Dashboard |

---

## 9. Hình ảnh giao diện

| Trang chủ (Home Page) | Đăng nhập & Đăng ký (Login / Register) |
| :---: | :---: |
| ![Home](screenshots/home.png) | ![Login](screenshots/login.png) |

| Giỏ hàng AJAX (Shopping Cart) | Thanh toán (Checkout) |
| :---: | :---: |
| ![Cart](screenshots/cart.png) | ![Checkout](screenshots/checkout.png) |

| Quản lý đơn hàng (Orders) | Trang quản trị (Admin Dashboard) |
| :---: | :---: |
| ![Order](screenshots/order.png) | ![Admin](screenshots/admin.png) |

---

## 10. Tác giả

- **Đoàn Việt An** — [@doanvietan](https://github.com/doanvietan)
- Dự án Đồ án Chuyên ngành 2 — Xây dựng Website Thương mại Điện tử Mỹ phẩm tích hợp AI & Thanh toán tự động.
