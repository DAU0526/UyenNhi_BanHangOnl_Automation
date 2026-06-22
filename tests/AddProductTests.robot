*** Settings ***
Resource    ../resources/common_keywords.resource
Resource    ../resources/page_objects/LoginPage.resource
Resource    ../resources/page_objects/HomePage.resource
Resource    ../resources/page_objects/ProductPage.resource
Resource    ../resources/page_objects/HomePage.resource
Resource    ../resources/page_objects/ProductPage.resource
Variables   ../resources/environment.variables.yml


Test Setup       Open Browser To Login Page
Test Teardown    Close Browser Session


*** Variables ***
${PRODUCT_NAME}        Bánh Gấu Nhân Kem Thiên Đường
${PRODUCT_PRICE}       45000
${PRODUCT_DESC}        Bánh gấu giòn rụm với lớp kem sữa béo ngậy tan chảy.
${PRODUCT_IMAGE}       /images/banhgau.JPG
${SALE_PRICE}          39000


*** Test Cases ***

TC_AP_01: Kiểm thử nhập chữ cái vào ô số lượng

    Login To System    Unhi1302    123456

    Wait Until Page Contains    🔥 SẢN PHẨM SALE TRONG NGÀY 🔥    5s


    Wait Until Element Is Visible
    ...    ${INPUT_QTY_FIRST_PRODUCT}
    ...    5s


    Nhập số lượng và kiểm tra
    ...    abc
    ...    1



TC_AP_02: Kiểm thử nhập ký tự đặc biệt vào ô số lượng

    Login To System    Unhi1302    123456

    Wait Until Page Contains    🔥 SẢN PHẨM SALE TRONG NGÀY 🔥    5s


    Nhập số lượng và kiểm tra
    ...    @#$%
    ...    1