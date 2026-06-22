*** Settings ***
Library    SeleniumLibrary

*** Keywords ***

Open Browser To Login Page

    Open Browser
    ...    http://localhost:3000/login
    ...    chrome

    Maximize Browser Window
Open Browser To Register Page

    Open Browser
    ...    http://localhost:3000/register
    ...    chrome

    Maximize Browser Window
Close Browser Session

    Close Browser