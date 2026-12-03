*** Settings ***
Library    SeleniumLibrary
Variables  ../Config/config.py

*** Keywords ***
Open ShopEasy
    ${options}=    Set Variable    add_argument("--start-maximized");add_argument("--disable-notifications")
    IF    '${HEADLESS}' == 'True'
        ${options}=    Set Variable    add_argument("--headless=new");add_argument("--window-size=1920,1080")
    END
    Open Browser    ${BASE_URL}/    ${BROWSER}    options=${options}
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
