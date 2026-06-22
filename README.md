# 🛒 Dự án Kiểm Thử Tự Động - Hệ Thống Tạp Hóa Trực Tuyến Poni

Dự án này áp dụng mô hình **Page Object Model (POM)** kết hợp với framework kiểm thử tự động **Robot Framework** và thư viện **SeleniumLibrary** nhằm tự động hóa quy trình kiểm thử các chức năng cốt lõi của website bán tạp hóa online.

---

## 📂 1. Cấu Trúc Thư Mục Dự Án (POM)

```text
robot-pom-template/
├── reports/                  # Nơi tự động xuất file báo cáo đồ thị (report.html)
├── resources/
│   ├── locators/             # Quản lý tập trung các thuộc tính ID/Xpath phần tử HTML
│   │   ├── LoginPageLocators.py
│   │   └── HomePageLocators.py
│   ├── page_objects/         # Định nghĩa các từ khóa hành động tương tác (Keywords)
│   │   ├── LoginPage.resource
│   │   ├── HomePage.resource
│   │   └── CheckoutPage.resource
│   ├── common_keywords.resource   # Khởi động/Đóng trình duyệt dùng chung
│   └── environment.variables.yml # Cấu hình tài khoản test, URL, môi trường trình duyệt
└── tests/                    # Kịch bản kiểm thử (Test Cases)
    ├── LoginTests.robot      # Luồng đăng nhập hệ thống và Validate chữ đỏ
    ├── RegisterTests.robot   # Luồng đăng ký tài khoản mới và Validate chữ đỏ
    ├── CartTests.robot       # Luồng thêm giỏ hàng nhanh ngoài danh sách trang chủ
    └── checkoutTests.robot   # Luồng mua hàng sale, tăng số lượng, thanh toán ví điện tử
```

---

## 🛠️ 2. Hướng Dẫn Cài Đặt và Cấu Hình Môi Trường

### Bước 1: Kích hoạt môi trường ảo Python (.venv)
Mở cửa sổ Terminal tại thư mục dự án và kích hoạt môi trường ảo để quản lý thư viện độc lập:
```powershell
# Trên Windows PowerShell:
..\.venv\Scripts\Activate.ps1
```

### Bước 2: Cài đặt đồng bộ các thư viện bắt buộc
Chạy lệnh sau để hệ thống tự động đọc file `requirements.txt` và cài đặt các thư viện liên quan:
```powershell
pip install -r requirements.txt
```

---

## 🚀 3. Hướng Dẫn Chạy Kiểm Thử Tự Động (Execution)

Trước khi chạy, hãy chắc chắn rằng hệ thống máy chủ **Web Node.js (`grocery-store`) đang hoạt động bình thường** tại cổng mạng `http://localhost:3000`.

### Cách 1: Chạy đồng loạt tất cả các bài test (Sinh 1 báo cáo tổng hợp)
```powershell
robot -d reports test/
```

### Cách 2: Chạy riêng lẻ từng tệp tính năng để debug lỗi
```powershell
# Kiểm thử chức năng Đăng Nhập
robot -d reports tests/LoginTests.robot

# Kiểm thử chức năng Đăng Ký
robot -d reports tests/RegisterTests.robot

# Kiểm thử chức năng Giỏ Hàng & Đặt Hàng Checkout
robot -d reports tests/checkoutTests.robot
```

---

## 📊 4. Xem Báo Cáo Kết Quả Kiểm Thử (Test Reports)

Sau khi chu trình kiểm thử tự động kết thúc, Robot Framework sẽ tự động đóng trình duyệt và xuất báo cáo kết quả dạng biểu đồ tròn trực quan.
1. Truy cập vào thư mục **`reports/`**.
2. Click đúp chuột vào file **`report.html`** để xem chi tiết thời gian chạy, số lượng Test Case thành công (`PASS`) hoặc thất bại (`FAIL`).
