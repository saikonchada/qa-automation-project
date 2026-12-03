
*** Settings ***
Library    SeleniumLibrary
Library    Collections
Resource   ../../Resources/UIKeywords.robot
Suite Setup    Open ShopEasy
Suite Teardown    Close ShopEasy


*** Test Cases ***
TC_UI_001_Home_Page_Loads
    Page Should Contain    ShopEasy Store
    Element Should Be Visible    id=products-link

TC_UI_002_Product_Link_Navigates
    Click Link    id=products-link
    Location Should Be    ${BASE_URL}/products

TC_UI_003_Product_List_Is_Visible
    Open Products Page
    Element Should Be Visible    id=product-list

TC_UI_004_Wireless_Mouse_Is_Displayed
    Open Products Page
    Verify Product Is Listed    Wireless Mouse

TC_UI_005_Keyboard_Is_Displayed
    Open Products Page
    Verify Product Is Listed    Mechanical Keyboard

TC_UI_006_USB_Hub_Is_Displayed
    Open Products Page
    Verify Product Is Listed    USB-C Hub

TC_UI_007_Monitor_Is_Displayed
    Open Products Page
    Verify Product Is Listed    Monitor 24 inch

TC_UI_008_Laptop_Stand_Is_Displayed
    Open Products Page
    Verify Product Is Listed    Laptop Stand

TC_UI_009_Product_Prices_Are_Displayed
    Open Products Page
    ${prices}=    Get WebElements    css:.price
    Length Should Be    ${prices}    5
    FOR    ${price}    IN    @{prices}
        ${value}=    Get Text    ${price}
        Should Match Regexp    ${value}    ^[0-9]+\.[0-9]{2}$
    END

TC_UI_010_Cart_Link_Is_Available
    Open Products Page
    Page Should Contain Link    View Cart
