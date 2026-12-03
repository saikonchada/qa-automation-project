*** Settings ***
Library    ../Libraries/DbLibrary.py

*** Keywords ***
Verify Product Row
    [Arguments]    ${product_id}    ${expected_name}    ${expected_price}    ${expected_stock}
    ${row}=    Query One    SELECT product_id,name,price,stock FROM products WHERE product_id=?    ${product_id}
    Should Not Be Equal    ${row}    ${None}
    Should Be Equal    ${row}[name]    ${expected_name}
    Should Be Equal As Numbers    ${row}[price]    ${expected_price}
    Should Be Equal As Integers    ${row}[stock]    ${expected_stock}
