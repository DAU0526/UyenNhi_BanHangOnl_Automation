*** Settings ***
Library      SeleniumLibrary
# Đảm bảo file HomePageLocators.py của bạn nằm đúng vị trí này
Variables    ../locators/HomePageLocators.py

*** Variables ***
# ĐÃ SỬA LỖI: Bổ sung đầy đủ ký tự ${ ở đầu toàn bộ các biến
${INPUT_RECEIVER_NAME}       id:receiverName
${INPUT_RECEIVER_PHONE}      id:receiverPhone
${INPUT_RECEIVER_ADDRESS}    id:receiverAddress

${RADIO_CASH}                id:paymentCash
${RADIO_WALLET}              id:paymentWallet

${BTN_CONFIRM_CHECKOUT}      id:btnConfirmCheckout
${BTN_CANCEL_CHECKOUT}       id:btnCancelCheckout


*** Keywords ***

Bấm nút thêm vào giỏ ngay ngoài danh sách
    # ĐÃ SỬA LỖI: Thụt lề chuẩn 4 dấu cách tăm tắp cho các câu lệnh bên trong
    Wait Until Element Is Visible    ${BTN_ADD_CART_FIRST_PRODUCT}    10s
    Click Button                     ${BTN_ADD_CART_FIRST_PRODUCT}

Điền thông tin giao hàng
    [Arguments]    ${name}    ${phone}    ${address}

    Wait Until Element Is Visible    ${INPUT_RECEIVER_NAME}    10s
    Clear Element Text               ${INPUT_RECEIVER_NAME}
    Input Text                       ${INPUT_RECEIVER_NAME}    ${name}

    Wait Until Element Is Visible    ${INPUT_RECEIVER_PHONE}    10s
    Clear Element Text               ${INPUT_RECEIVER_PHONE}
    Input Text                       ${INPUT_RECEIVER_PHONE}    ${phone}

    Wait Until Element Is Visible    ${INPUT_RECEIVER_ADDRESS}    10s
    Clear Element Text               ${INPUT_RECEIVER_ADDRESS}
    Input Text                       ${INPUT_RECEIVER_ADDRESS}    ${address}


Chọn thanh toán tiền mặt
    Wait Until Element Is Visible    ${RADIO_CASH}    10s
    Click Element                    ${RADIO_CASH}


Chọn thanh toán ví điện tử
    Wait Until Element Is Visible    ${RADIO_WALLET}    10s
    Click Element                    ${RADIO_WALLET}


Xác nhận đặt hàng
    Wait Until Element Is Visible    ${BTN_CONFIRM_CHECKOUT}    10s
    Click Button                     ${BTN_CONFIRM_CHECKOUT}

Hủy quy trình thanh toán quay về giỏ hàng
    Wait Until Element Is Visible    ${BTN_CANCEL_CHECKOUT}    10s
    Click Link                       ${BTN_CANCEL_CHECKOUT}
