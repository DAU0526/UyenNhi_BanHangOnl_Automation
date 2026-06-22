*** Settings ***
Library    SeleniumLibrary
Library    String

Resource    ../resources/common_keywords.resource
Resource    ../resources/page_objects/RegisterPage.resource

Test Setup       Open Browser To Register Page
Test Teardown    Close Browser Session

*** Test Cases ***

Register Success

    # Tạo tài khoản mới mỗi lần chạy test
    ${username}=    Generate Random String    8    [LETTERS]
    ${email}=       Set Variable    ${username}@gmail.com


    Register New User
    ...    ${username}
    ...    Nguyen Automation
    ...    Nam
    ...    ${email}
    ...    0901234567
    ...    Da Nang
    ...    111111


    Sleep    2s


    Wait Until Page Contains
    ...    Đăng ký thành công
    ...    10s
Register Empty Username
    # Để trống tên đăng nhập bằng biến ${EMPTY}
    Register New User
    ...    ${EMPTY}
    ...    Test User
    ...    Nam
    ...    test@gmail.com
    ...    0901234567
    ...    Da Nang
    ...    123456
    Sleep    2s
    # Xác thực hệ thống hiện chữ đỏ validate chặn form tại trang chủ
    Wait Until Page Contains    Tên đăng nhập không được để trống.    5s
    Location Should Contain     register

Register Empty Password
    # Để trống mật khẩu bằng biến ${EMPTY}
    Register New User
    ...    testuser
    ...    Test User
    ...    Nam
    ...    test@gmail.com
    ...    0901234567
    ...    Da Nang
    ...    ${EMPTY}
    Sleep    2s
    # Xác thực hiển thị chữ đỏ validate trống mật khẩu
    Wait Until Page Contains    Mật khẩu không được để trống.    5s
    Location Should Contain     register

Register Empty Email
    # Để trống Email bằng biến ${EMPTY}
    Register New User
    ...    testuser
    ...    Test User
    ...    Nam
    ...    ${EMPTY}
    ...    0901234567
    ...    Da Nang
    ...    123456
    Sleep    2s
    # Xác thực hiển thị chữ đỏ validate trống email
    Wait Until Page Contains    Email không được để trống.    5s
    Location Should Contain     register

Verify Login Link
    # Kiểm thử tính năng điều hướng quay trở lại trang đăng nhập bằng liên kết chân trang
    Click Link    Đăng nhập tại đây
    Sleep    2s
    Wait Until Location Contains    login
