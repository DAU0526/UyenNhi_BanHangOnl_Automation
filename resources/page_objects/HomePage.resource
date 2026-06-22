*** Settings ***
Library    SeleniumLibrary
Variables  ../locators/HomePageLocators.py


*** Keywords ***

Thay đổi số lượng trực tiếp tại danh sách
    [Arguments]    ${qty}
    Wait Until Element Is Visible    ${INPUT_QTY_FIRST_PRODUCT}    10s
    Press Keys                       ${INPUT_QTY_FIRST_PRODUCT}    CTRL+A
    Press Keys                       ${INPUT_QTY_FIRST_PRODUCT}    BACKSPACE
    Input Text                       ${INPUT_QTY_FIRST_PRODUCT}    ${qty}
    Press Keys                       ${INPUT_QTY_FIRST_PRODUCT}    TAB


Thêm sản phẩm đầu tiên vào giỏ hàng
    Wait Until Element Is Visible    ${BTN_ADD_CART_FIRST_PRODUCT}    10s
    Click Element                    ${BTN_ADD_CART_FIRST_PRODUCT}


Thêm sản phẩm đầu tiên vào mục yêu thích
    Wait Until Element Is Visible    ${BTN_FAV_FIRST_PRODUCT}    10s
    Click Element                    ${BTN_FAV_FIRST_PRODUCT}


Bấm tăng số lượng trong giỏ hàng
    Wait Until Element Is Visible    ${BTN_PLUS_CART}    10s
    Click Element                    ${BTN_PLUS_CART}


Bấm xóa sản phẩm khỏi giỏ hàng
    Wait Until Element Is Visible    ${BTN_DELETE_CART}    10s
    Click Element                    ${BTN_DELETE_CART}


Tiến hành bấm thanh toán đơn hàng
    Wait Until Element Is Visible    ${BTN_CHECKOUT}    10s
    Click Element                    ${BTN_CHECKOUT}

Điền thông tin và khởi tạo sản phẩm mới
    [Arguments]    ${p_name}    ${p_price}    ${p_desc}    ${p_image}    ${is_sale}    ${p_sale_price}
    Wait Until Element Is Visible    ${TXT_NEW_PROD_NAME}    10s
    Input Text     ${TXT_NEW_PROD_NAME}       ${p_name}
    Input Text     ${TXT_NEW_PROD_PRICE}      ${p_price}
    Input Text     ${TXT_NEW_PROD_DESC}       ${p_desc}
    Input Text     ${TXT_NEW_PROD_IMAGE}      ${p_image}
    
    # Xử lý chọn loại sản phẩm có chương trình Sale hay không
    IF    '${is_sale}' == 'true'
        Click Element    ${RAD_SALE_YES}
        Input Text       ${TXT_NEW_SALE_PRICE}    ${p_sale_price}
    ELSE
        Click Element    ${RAD_SALE_NO}
    END
    
    Click Button   ${BTN_SUBMIT_PRODUCT}

Nhập số lượng và kiểm tra
    [Arguments]    ${input_value}    ${expected_value}

    Wait Until Element Is Visible
    ...    ${INPUT_QTY_FIRST_PRODUCT}
    ...    5s


    Click Element
    ...    ${INPUT_QTY_FIRST_PRODUCT}


    Press Keys
    ...    ${INPUT_QTY_FIRST_PRODUCT}
    ...    CTRL+A


    Press Keys
    ...    ${INPUT_QTY_FIRST_PRODUCT}
    ...    BACKSPACE


    Input Text
    ...    ${INPUT_QTY_FIRST_PRODUCT}
    ...    ${input_value}


    Press Keys
    ...    ${INPUT_QTY_FIRST_PRODUCT}
    ...    TAB


    Sleep    1s


    ${current_val}=    
    ...    Get Value
    ...    ${INPUT_QTY_FIRST_PRODUCT}


    Should Be Equal As Strings
    ...    ${current_val}
    ...    ${expected_value}