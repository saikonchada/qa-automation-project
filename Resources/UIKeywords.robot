
*** Settings ***
Library    SeleniumLibrary
Variables  ../Config/config.py

*** Keywords ***
Open ShopEasy
    Open Browser    ${BASE_URL}/    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${WAIT_TIMEOUT}
    Wait Until Page Contains    ShopEasy Store

Open Products Page
    Go To    ${BASE_URL}/products
    Wait Until Element Is Visible    id=product-list

Verify Product Is Listed
    [Arguments]    ${product_name}
    Page Should Contain    ${product_name}

Close ShopEasy
    Close All Browsers
