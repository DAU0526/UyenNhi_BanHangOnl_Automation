*** Settings ***
Library    SeleniumLibrary
Variables    ../locators/ProductPageLocators.py


*** Keywords ***

Điền thông tin và khởi tạo sản phẩm mới
    [Arguments]    ${name}    ${price}    ${desc}    ${image}    ${sale}    ${sale_price}

    Wait Until Element Is Visible    ${INPUT_PRODUCT_NAME}    10s

    Input Text    ${INPUT_PRODUCT_NAME}    ${name}

    Input Text    ${INPUT_PRODUCT_PRICE}    ${price}

    Input Text    ${INPUT_PRODUCT_DESC}    ${desc}

    Input Text    ${INPUT_PRODUCT_IMAGE}    ${image}


    IF    '${sale}' == 'true'
        Chọn sản phẩm Sale    ${sale_price}
    END


    Click Button    ${BTN_CREATE_PRODUCT}



Chọn sản phẩm Sale
    [Arguments]    ${sale_price}

    Select Checkbox    ${CHECKBOX_SALE}

    Input Text    ${INPUT_SALE_PRICE}    ${sale_price}