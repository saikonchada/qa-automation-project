
*** Settings ***
Library    Collections
Resource    ../../Resources/APIKeywords.robot
Suite Setup    Log    Starting API suite

*** Test Cases ***
TC_API_001_Health_Check
    ${r}=    Get API    /health
    Should Be Equal As Integers    ${r}[status]    200
    Should Be Equal    ${r}[body][status]    ok

TC_API_002_Get_All_Products
    ${r}=    Get API    /api/products
    Should Be Equal As Integers    ${r}[status]    200
    Length Should Be    ${r}[body]    5

TC_API_003_Get_Product_By_Valid_ID
    ${r}=    Get API    /api/products/101
    Should Be Equal As Integers    ${r}[status]    200
    Should Be Equal    ${r}[body][name]    Wireless Mouse
    Should Be Equal As Numbers    ${r}[body][price]    599

TC_API_004_Get_Nonexistent_Product
    ${r}=    Get API    /api/products/99999
    Should Be Equal As Integers    ${r}[status]    404
    Should Be Equal    ${r}[body][error]    Product not found

TC_API_005_Create_User
    ${id}=    Evaluate    __import__('uuid').uuid4().hex
    ${email}=    Set Variable    api.user.${id}@example.test
    ${payload}=    Create Dictionary    name=API Test User    email=${email}    password=Pass@123
    ${r}=    Post API    /api/users    ${payload}
    Should Be Equal As Integers    ${r}[status]    201
    Should Be Equal    ${r}[body][message]    User created successfully
    Should Be Equal    ${r}[body][email]    ${email}

TC_API_006_Reject_User_With_Missing_Field
    ${payload}=    Create Dictionary    name=No Email    password=Pass@123
    ${r}=    Post API    /api/users    ${payload}
    Should Be Equal As Integers    ${r}[status]    400
    Should Be Equal    ${r}[body][error]    Name, email and password are required

TC_API_007_Reject_Duplicate_Email
    ${id}=    Evaluate    __import__('uuid').uuid4().hex
    ${email}=    Set Variable    duplicate.${id}@example.test
    ${payload}=    Create Dictionary    name=Duplicate User    email=${email}    password=Pass@123
    ${first}=    Post API    /api/users    ${payload}
    Should Be Equal As Integers    ${first}[status]    201
    ${second}=    Post API    /api/users    ${payload}
    Should Be Equal As Integers    ${second}[status]    409
    Should Be Equal    ${second}[body][error]    Email already exists


TC_API_008_Add_Product_To_Cart
    ${id}=    Evaluate    __import__('uuid').uuid4().hex
    ${email}=    Set Variable    cart.${id}@example.test
    ${user}=    Create Dictionary    name=Cart User    email=${email}    password=Pass@123
    ${u}=    Post API    /api/users    ${user}
    Should Be Equal As Integers    ${u}[status]    201

    ${product_id}=    Convert To Integer    101
    ${quantity}=    Convert To Integer    2

    ${payload}=    Create Dictionary    user_id=${u}[body][user_id]    product_id=${product_id}    quantity=${quantity}

    ${r}=    Post API    /api/cart    ${payload}
    #Log To Console    Cart response: ${r}

    Should Be Equal As Integers    ${r}[status]    201
    Should Be Equal As Integers    ${r}[body][quantity]    2


TC_API_009_Reject_Zero_Cart_Quantity
    ${id}=    Evaluate    __import__('uuid').uuid4().hex
    ${email}=    Set Variable    qty.${id}@example.test
    ${user}=    Create Dictionary    name=Qty User    email=${email}    password=Pass@123
    ${u}=    Post API    /api/users    ${user}
    Should Be Equal As Integers    ${u}[status]    201
    ${payload}=    Create Dictionary    user_id=${u}[body][user_id]    product_id=101    quantity=0
    ${r}=    Post API    /api/cart    ${payload}
    Should Be Equal As Integers    ${r}[status]    400
    Should Be Equal    ${r}[body][error]    user_id, product_id and positive quantity are required

TC_API_010_Checkout_Empty_Cart_Is_Rejected
    ${id}=    Evaluate    __import__('uuid').uuid4().hex
    ${email}=    Set Variable    empty.${id}@example.test
    ${user}=    Create Dictionary    name=Empty User    email=${email}    password=Pass@123
    ${u}=    Post API    /api/users    ${user}
    Should Be Equal As Integers    ${u}[status]    201
    ${payload}=    Create Dictionary    user_id=${u}[body][user_id]
    ${r}=    Post API    /api/checkout    ${payload}
    Should Be Equal As Integers    ${r}[status]    400
    Should Be Equal    ${r}[body][error]    Cart is empty
