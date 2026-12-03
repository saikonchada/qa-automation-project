*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Variables  ../Config/config.py

*** Keywords ***
Open ShopEasy
    ${jenkins_home}=    Get Environment Variable    JENKINS_HOME    default=
    ${options}=    Evaluate    __import__('selenium.webdriver', fromlist=['ChromeOptions']).ChromeOptions()

    IF    $jenkins_home != $EMPTY
        Call Method    ${options}    add_argument    --headless=new
        Call Method    ${options}    add_argument    --no-sandbox
        Call Method    ${options}    add_argument    --disable-dev-shm-usage
        Call Method    ${options}    add_argument    --disable-gpu
        Call Method    ${options}    add_argument    --window-size=1920,1080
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
