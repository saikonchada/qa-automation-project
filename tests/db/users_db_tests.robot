*** Settings ***
Documentation     Database (SQL) tests.
Resource          ../../imports/db_imports.resource
Suite Setup       Connect To Test Database
Suite Teardown    Disconnect From Test Database
Force Tags        db

*** Test Cases ***
TC12 User Name Should Match
    [Tags]    smoke
    ${name}=    Get User Name By Id    1
    Should Be Equal    ${name}    Ravi

TC13 Active Users Count Should Be Two
    [Tags]    regression
    ${count}=    Get User Count By Status    ACTIVE
    Should Be Equal As Integers    ${count}    2

TC14 Total Users Should Be Three
    [Tags]    regression
    Total Users Should Be    3
