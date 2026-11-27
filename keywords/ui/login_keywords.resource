*** Settings ***
Library           SeleniumLibrary
Resource          ../../variables/locators/login_locators.resource

*** Keywords ***
Enter Username
    [Arguments]    ${username}
    Input Text    ${LOGIN_USERNAME}    ${username}

Enter Password
    [Arguments]    ${password}
    Input Password    ${LOGIN_PASSWORD}    ${password}

Click Login
    Click Button    ${LOGIN_BUTTON}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login

Login Error Should Contain
    [Arguments]    ${expected_text}
    Wait Until Element Is Visible    ${LOGIN_ERROR}
    Element Should Contain           ${LOGIN_ERROR}    ${expected_text}

Login Page Should Be Open
    Wait Until Element Is Visible    ${LOGIN_BUTTON}
