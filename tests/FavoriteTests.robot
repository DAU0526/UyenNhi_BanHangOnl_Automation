*** Settings ***
Resource    ../resources/common_keywords.resource
Resource    ../resources/page_objects/LoginPage.resource
Resource    ../resources/page_objects/HomePage.resource
Variables   ../resources/environment.variables.yml

Test Setup       Open Browser To Login Page
Test Teardown    Close Browser Session

*** Test Cases ***

FT_01_Thêm sản phẩm vào danh sách yêu thích thành công
    Login To System    Unhi1302    123456

   Thêm sản phẩm đầu tiên vào mục yêu thích

    Wait Until Page Contains    Sản Phẩm Yêu Thích Của Bạn    10s
    Page Should Contain    Xem chi tiết

FT_02_Kiểm tra trang yêu thích hiển thị đúng tiêu đề
    # 1. Thực hiện đăng nhập hệ thống thành viên chuẩn
    Login To System    Unhi1302    123456
    
    # BỔ SUNG: Chờ 2 giây để trình duyệt lưu Session tài khoản vào Cookie/MongoDB
    Sleep    2s
    
    # 2. Thực hiện điều hướng trực tiếp sang liên kết trang yêu thích
    Go To    ${URL}/favorites
    
    # 3. Sử dụng lệnh đợi nội dung chữ hiển thị rõ ràng trên giao diện Modern UI màu tím
    Wait Until Page Contains    Sản Phẩm Yêu Thích Của Bạn    10s
    Page Should Contain         Sản Phẩm Yêu Thích Của Bạn

FT_03_Kiểm tra sản phẩm yêu thích có nút xem chi tiết
    Login To System    Unhi1302    123456

    Go To    ${URL}/favorites

    Element Should Be Visible
    ...    xpath=//a[contains(text(),'Xem chi tiết')]

FT_04_Mở chi tiết sản phẩm từ danh sách yêu thích
    Login To System    Unhi1302    123456

    Go To    ${URL}/favorites

    Click Element
    ...    xpath=(//a[contains(text(),'Xem chi tiết')])[1]

    Location Should Contain    /products/

FT_05_Kiểm tra nút quay về trang chủ
    Login To System    Unhi1302    123456
    Sleep    2s
    
    Go To    ${URL}/favorites
    # Đợi trang Yêu thích tải xong giao diện
    Wait Until Page Contains    Sản Phẩm Yêu Thích Của Bạn    10s
    
    # SỬA TẠI ĐÂY: Sử dụng XPath tìm theo chữ hiển thị để click bách phát bách trúng, không lo sai class
    Wait Until Element Is Visible    xpath://a[contains(text(), 'trang chủ') or contains(text(), 'Home')]    10s
    Click Element                    xpath://a[contains(text(), 'trang chủ') or contains(text(), 'Home')]
    Sleep    2s
    
    # SỬA TẠI ĐÂY: Thêm dấu / vào sau biến ${URL} để khớp tuyệt đối với địa chỉ trang chủ thực tế của trình duyệt
    Location Should Be    ${URL}/
