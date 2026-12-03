*** Settings ***
Library    ../Libraries/ApiLibrary.py

*** Keywords ***
Get API
    [Arguments]    ${path}
    ${result}=    Api Get    ${path}
    RETURN    ${result}
Post API
    [Arguments]    ${path}    ${payload}
    ${result}=    Api Post    ${path}    ${payload}
    RETURN    ${result}
Put API
    [Arguments]    ${path}    ${payload}
    ${result}=    Api Put    ${path}    ${payload}
    RETURN    ${result}
Delete API
    [Arguments]    ${path}    ${payload}
    ${result}=    Api Delete    ${path}    ${payload}
    RETURN    ${result}
