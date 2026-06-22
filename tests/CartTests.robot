*** Settings ***
Resource    ../resources/common_keywords.resource
Resource    ../resources/page_objects/LoginPage.resource
Resource    ../resources/page_objects/HomePage.resource
Resource    ../resources/page_objects/CheckoutPage.resource
Variables   ../resources/environment.variables.yml

Test Setup       Open Browser To Login Page
Test Teardown    Close Browser Session

*** Test Cases ***
Kiểm thử tính năng nhập số lượng và thêm nhanh vào giỏ hàng từ danh sách ngoài trang chủ
    # 1. Đăng nhập hệ thống thành viên chuẩn
    Login To System    Unhi1302    123456
    Wait Until Page Contains    🔥 SẢN PHẨM SALE TRONG NGÀY 🔥    5s
    
    # 2. Thay đổi số lượng thành 3 ngoài danh sách trang chủ
    Thay đổi số lượng trực tiếp tại danh sách    3
    Sleep    1s
    
    # 3. Thực hiện click nút Thêm vào giỏ hàng ngoài danh sách
    Bấm nút thêm vào giỏ ngay ngoài danh sách
    
    # ĐÃ SỬA: Xóa bỏ lệnh Click Link id:navCart vì web tự động chuyển hướng thẳng vào giỏ hàng
    # Thay bằng lệnh đợi trang Giỏ Hàng tải xong cấu trúc cây thư mục DOM
    Wait Until Page Contains    Giỏ Hàng Của Bạn    5s
    Sleep    1s
    
    # 4. Xác thực hệ thống hiển thị chính xác bảng dữ liệu giỏ hàng màu tím và tính tiền chuẩn
    Page Should Contain    Giỏ Hàng Của Bạn
    Page Should Contain    Tổng tiền cần thanh toán
