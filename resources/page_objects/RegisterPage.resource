*** Settings ***
Library    SeleniumLibrary

Variables    ../locators/RegisterPageLocators.py

*** Keywords ***

Input Username
    [Arguments]    ${username}
    Input Text    ${USERNAME_INPUT}    ${username}

Input Fullname
    [Arguments]    ${fullname}
    Input Text    ${FULLNAME_INPUT}    ${fullname}

Input Gender
    [Arguments]    ${gender}
    Input Text    ${GENDER_INPUT}    ${gender}

Input Email
    [Arguments]    ${email}
    Input Text    ${EMAIL_INPUT}    ${email}

Input Phone
    [Arguments]    ${phone}
    Input Text    ${PHONE_INPUT}    ${phone}

Input Address
    [Arguments]    ${address}
    Input Text    ${ADDRESS_INPUT}    ${address}

Input Register Password
    [Arguments]    ${password}
    Input Password    ${PASSWORD_INPUT}    ${password}

Click Register Button
    Click Button    ${REGISTER_BUTTON}

Register New User
    [Arguments]
    ...    ${username}
    ...    ${fullname}
    ...    ${gender}
    ...    ${email}
    ...    ${phone}
    ...    ${address}
    ...    ${password}

    Input Username    ${username}
    Input Fullname    ${fullname}
    Input Gender      ${gender}
    Input Email       ${email}
    Input Phone       ${phone}
    Input Address     ${address}
    Input Register Password    ${password}

    Click Register Button