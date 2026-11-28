*** Settings ***
Documentation     Login feature UI tests.
Resource          ../../imports/ui_imports.resource
Test Setup        Open Application
Test Teardown     Test Teardown Steps
Force Tags        ui    login

*** Test Cases ***
TC01 Valid User Can Login
    [Tags]    smoke
    Login With Credentials    ${valid_user}[username]    ${valid_user}[password]
    Inventory Page Should Be Open

TC02 Invalid User Cannot Login
    [Tags]    regression
    Login With Credentials    ${invalid_user}[username]    ${invalid_user}[password]
    Login Error Should Contain    Username and password do not match

TC03 Locked User Cannot Login
    [Tags]    regression
    Login With Credentials    ${locked_user}[username]    ${locked_user}[password]
    Login Error Should Contain    locked out

TC04 Login Without Credentials Shows Error
    [Tags]    regression
    Click Login
    Login Error Should Contain    Username is required

TC15 Login Page Should Open
    [Tags]    smoke
    Login Page Should Be Open    
