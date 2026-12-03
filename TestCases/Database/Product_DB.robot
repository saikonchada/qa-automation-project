*** Settings ***
Resource    ../../Resources/DBKeywords.robot

*** Test Cases ***
TC_DB_001_Validate_Mouse_Record
    Verify Product Row    101    Wireless Mouse    599    20

TC_DB_002_Validate_Keyboard_Record
    Verify Product Row    102    Mechanical Keyboard    2499    15

TC_DB_003_Validate_USB_Hub_Record
    Verify Product Row    103    USB-C Hub    1499    10

TC_DB_004_Validate_Monitor_Record
    Verify Product Row    104    Monitor 24 inch    8999    8

TC_DB_005_Validate_Laptop_Stand_Record
    Verify Product Row    105    Laptop Stand    999    25

TC_DB_006_Validate_Product_Count
    ${rows}=    Query All    SELECT product_id FROM products
    Length Should Be    ${rows}    5

TC_DB_007_Validate_No_Negative_Product_Prices
    ${rows}=    Query All    SELECT price FROM products WHERE price < 0
    Length Should Be    ${rows}    0

TC_DB_008_Validate_No_Negative_Stock
    ${rows}=    Query All    SELECT stock FROM products WHERE stock < 0
    Length Should Be    ${rows}    0

TC_DB_009_Validate_Product_ID_Uniqueness
    ${rows}=    Query All    SELECT product_id,COUNT(*) AS total FROM products GROUP BY product_id HAVING COUNT(*) > 1
    Length Should Be    ${rows}    0

TC_DB_010_Validate_Required_Product_Fields
    ${rows}=    Query All    SELECT product_id FROM products WHERE name IS NULL OR category IS NULL OR price IS NULL OR stock IS NULL
    Length Should Be    ${rows}    0
