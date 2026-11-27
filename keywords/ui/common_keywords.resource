*** Settings ***
Library           SeleniumLibrary
Library           ../../libraries/CustomUtils.py

*** Keywords ***
Open Application
    [Documentation]    Opens browser. Headless mode is controlled by ${HEADLESS}.
    ${options}=    Set Variable    add_argument("--start-maximized");add_argument("--disable-notifications")
    IF    '${HEADLESS}' == 'True'
        ${options}=    Set Variable    add_argument("--headless=new");add_argument("--window-size=1920,1080")
    END
    Open Browser    ${BASE_URL}    ${BROWSER}    options=${options}
    Set Selenium Timeout    ${TIMEOUT}

Close Application
    Close All Browsers

Capture Screenshot On Failure
    ${time}=    Get Current Timestamp
    Run Keyword If Test Failed    Capture Page Screenshot    failed_${time}.png

Test Teardown Steps
    Capture Screenshot On Failure
    Close Application
