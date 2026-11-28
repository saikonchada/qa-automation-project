*** Settings ***
Documentation     Products page UI tests.
Resource          ../../imports/ui_imports.resource
Test Setup        Login As Valid User
Test Teardown     Test Teardown Steps
Force Tags        ui    inventory

*** Test Cases ***
TC05 Add One Product To Cart
    [Tags]    smoke
    Add Product To Cart    sauce-labs-backpack
    Cart Count Should Be    1

TC06 Add Two Products To Cart
    [Tags]    regression
    Add Product To Cart    sauce-labs-backpack
    Add Product To Cart    sauce-labs-bike-light
    Cart Count Should Be    2

TC07 User Can Logout
    [Tags]    regression
    Logout From Application
    Login Page Should Be Open


TC16 Cart Is Empty After Login
    [Tags]    regression
    Page Should Not Contain Element    ${CART_BADGE}

    