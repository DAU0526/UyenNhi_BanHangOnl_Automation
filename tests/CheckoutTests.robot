*** Settings ***
Resource    ../resources/common_keywords.resource
Resource    ../resources/page_objects/LoginPage.resource
Resource    ../resources/page_objects/HomePage.resource
# BỔ SUNG: Khai báo liên kết tệp chứa các từ khóa điền thông tin giao nhận mới của bạn
Resource    ../resources/page_objects/CheckoutPage.resource
Variables   ../resources/environment.variables.yml

# Đồng bộ cấu trúc đóng mở trình duyệt sạch giống file LoginTests.robot của bạn
Test Setup       Open Browser To Login Page
Test Teardown    Close Browser Session

*** Test Cases ***

Checkout Success - Mua hàng và thanh toán thành công
    # Sử dụng từ khóa đăng nhập chuẩn hóa từ LoginPage.resource
    Login To System    Unhi1302    123456
    Wait Until Page Contains    🔥 SẢN PHẨM SALE TRONG NGÀY 🔥    5s
    
    # Thực hiện tăng số lượng lên 2 ngoài trang chủ và thêm vào giỏ
    Thay đổi số lượng trực tiếp tại danh sách    2
    Bấm nút thêm vào giỏ ngay ngoài danh sách
    Sleep    2s
    
    # Tại trang giỏ hàng, bấm nút cộng (+) để tăng số lượng lên 3
    Wait Until Element Is Visible    ${BTN_PLUS_CART}    5s
    Click Button    ${BTN_PLUS_CART}
    Sleep    1s
    
    # Tiến hành chuyển sang luồng thanh toán biểu mẫu giao nhận
    Click Link    ${BTN_CHECKOUT}
    
    # SỬA ĐỒNG BỘ: Gọi các từ khóa ngắn gọn, tường minh bạn vừa viết trong CheckoutPage.resource
    Điền thông tin giao hàng    Đặng Poni Tester    0935123456    456 Trần Phú, Đà Nẵng
    Chọn thanh toán ví điện tử
    Xác nhận đặt hàng
    Sleep    2s
    Page Should Contain    Đặt Hàng Thành Công!

Checkout Failed - Để trống họ tên
    Login To System    Unhi1302    123456
    Wait Until Page Contains    🔥 SẢN PHẨM SALE TRONG NGÀY 🔥    5s
    
    Thay đổi số lượng trực tiếp tại danh sách    1
    Bấm nút thêm vào giỏ ngay ngoài danh sách
    Sleep    1s
    
    Click Link    ${BTN_CHECKOUT}
    
    # Để trống họ tên bằng biến ${EMPTY} và gọi bộ từ khóa mới
    Điền thông tin giao hàng    ${EMPTY}    0935123456    456 Trần Phú, Đà Nẵng
    Xác nhận đặt hàng
    Wait Until Page Contains    Tên người nhận không được để trống.    5s

Checkout Failed - Để trống số điện thoại
    Login To System    Unhi1302    123456
    Wait Until Page Contains    🔥 SẢN PHẨM SALE TRONG NGÀY 🔥    5s
    
    Thay đổi số lượng trực tiếp tại danh sách    1
    Bấm nút thêm vào giỏ ngay ngoài danh sách
    Sleep    1s
    
    Click Link    ${BTN_CHECKOUT}
    
    # Để trống số điện thoại bằng biến ${EMPTY} và gọi bộ từ khóa mới
    Điền thông tin giao hàng    Đặng Poni Tester    ${EMPTY}    456 Trần Phú, Đà Nẵng
    Xác nhận đặt hàng
    Wait Until Page Contains    Số điện thoại nhận hàng không được để trống.    5s

Checkout Failed - Để trống địa chỉ
    Login To System    Unhi1302    123456
    Wait Until Page Contains    🔥 SẢN PHẨM SALE TRONG NGÀY 🔥    5s
    
    Thay đổi số lượng trực tiếp tại danh sách    1
    Bấm nút thêm vào giỏ ngay ngoài danh sách
    Sleep    1s
    
    Click Link    ${BTN_CHECKOUT}
    
    # Để trống địa chỉ nhận hàng bằng biến ${EMPTY} và gọi bộ từ khóa mới
    Điền thông tin giao hàng    Đặng Poni Tester    0935123456    ${EMPTY}
    Xác nhận đặt hàng
    Wait Until Page Contains    Địa chỉ giao hàng không được để trống.    5s
