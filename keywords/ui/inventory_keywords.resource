*** Settings ***
Library           SeleniumLibrary
Resource          ../../variables/locators/inventory_locators.resource

*** Keywords ***
Inventory Page Should Be Open
    Wait Until Element Is Visible    ${INVENTORY_TITLE}
    Element Text Should Be           ${INVENTORY_TITLE}    Products

Add Product To Cart
    [Arguments]    ${product_id}
    Wait Until Element Is Visible    ${ADD_TO_CART_PREFIX}${product_id}
    Click Button                     ${ADD_TO_CART_PREFIX}${product_id}
    Wait Until Element Is Visible    ${REMOVE_FROM_CART_PREFIX}${product_id}

Cart Count Should Be
    [Arguments]    ${expected_count}
    Wait Until Keyword Succeeds    5s    500ms
    ...    Element Text Should Be    ${CART_BADGE}    ${expected_count}

Logout From Application
    Click Button                     ${MENU_BUTTON}
    Wait Until Element Is Visible    ${LOGOUT_LINK}
    Click Link                       ${LOGOUT_LINK}
