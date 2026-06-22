*** Settings ***
Library    SeleniumLibrary
Variables    ../locators/LoginPageLocators.py

*** Keywords ***

Enter Username
    [Arguments]    ${username}
    Input Text    ${USERNAME_INPUT}    ${username}

Enter Password
    [Arguments]    ${password}
    SeleniumLibrary.Input Password
    ...    ${PASSWORD_INPUT}
    ...    ${password}

Click Login Button
    Click Button    ${LOGIN_BUTTON}

Login To System
    [Arguments]    ${username}    ${password}

    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button

Logout

    Click Element    ${LOGOUT_LINK}

    Wait Until Location Contains
    ...    login