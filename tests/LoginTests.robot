*** Settings ***
Resource    ../resources/common_keywords.resource
Resource    ../resources/page_objects/LoginPage.resource

Test Setup       Open Browser To Login Page
Test Teardown    Close Browser Session

*** Test Cases ***

Login Success
    # Kiểm thử đăng nhập thành công với tài khoản chuẩn
    Login To System    Unhi1302    123456
    Sleep    2s
    Wait Until Page Contains    Đăng xuất

Login Failed - Wrong Credentials (Backend)
    # SỬA TẠI ĐÂY: Nhập tài khoản > 5 ký tự nhưng không tồn tại trong hệ thống
    # Dữ liệu sẽ chạy lên Backend MongoDB và trả về trang thông báo lỗi "Sai thông tin!"
    Login To System    Taikhoansai123    111111
    Wait Until Page Contains    Sai thông tin!    5s
    Sleep    2s
    Page Should Contain Link    Thử lại

Login Failed - Username Too Short (Client Validate)
    # SỬA TẠI ĐÂY: Nhập tài khoản "abc" (3 ký tự) để kiểm tra tính năng CHỮ ĐỎ validation
    Login To System    abc    111111
    # Xác thực hệ thống hiện đúng dòng chữ thông báo màu đỏ và khóa form không chuyển trang
    Wait Until Page Contains    Tên đăng nhập phải chứa tối thiểu từ 5 ký tự trở lên.    5s
    Sleep    2s
    Location Should Contain     login

Login With Empty Username
    Login To System    ${EMPTY}    123456
    Sleep    2s
    # Khi bỏ trống, form bị giữ lại tại trang đăng nhập và hiện chữ đỏ cảnh báo
    Wait Until Page Contains    Tên đăng nhập không được để trống.    5s
    Location Should Contain     login

Login With Empty Password
    Login To System    Unhi1302    ${EMPTY}
    Sleep    2s
    # Khi bỏ trống mật khẩu, hệ thống hiện chữ đỏ cảnh báo trống mật khẩu
    Wait Until Page Contains    Mật khẩu đăng nhập không được để trống.    5s
    Location Should Contain     login

Login With Empty Username And Password
    Login To System    ${EMPTY}    ${EMPTY}
    Sleep    2s
    Location Should Contain     login

Verify Logout Function
    Login To System    Unhi1302    123456
    Wait Until Page Contains    Đăng xuất
    Click Link    Đăng xuất
    Sleep    2s
    Wait Until Location Contains    login

Verify Register Link
    Click Link    Đăng ký ngay
    Sleep    2s
    Wait Until Location Contains    register
