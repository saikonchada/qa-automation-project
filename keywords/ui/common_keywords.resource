*** Settings ***
Library           SeleniumLibrary
Library           ../../libraries/CustomUtils.py

*** Keywords ***
Open Application
    [Documentation]    Opens browser. Headless mode is controlled by ${HEADLESS}.
    ${options}=    Set Variable    add_argument("--start-maximized");add_argument("--disable-notifications");add_argument("--disable-features=PasswordLeakDetection,PasswordCheck");add_experimental_option("prefs", {"credentials_enable_service": False, "profile.password_manager_enabled": False, "profile.password_manager_leak_detection": False})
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
