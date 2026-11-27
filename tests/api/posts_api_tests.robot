*** Settings ***
Documentation     Posts API tests.
Resource          ../../imports/api_imports.resource
Suite Setup       Create API Session
Force Tags        api

*** Test Cases ***
TC08 Get Single Post
    [Tags]    smoke
    ${response}=    Get Post By Id    1
    Status Code Should Be    ${response}    200
    Should Be Valid Post     ${response.json()}
    Should Be Equal As Integers    ${response.json()}[id]    1

TC09 Get All Posts Returns 100 Records
    [Tags]    regression
    ${response}=    Get All Posts
    Length Should Be    ${response.json()}    100

TC10 Create New Post
    [Tags]    regression
    ${response}=    Create Post    QA Title    QA Body    5
    Status Code Should Be    ${response}    201
    Should Be Equal    ${response.json()}[title]    QA Title

TC11 Get Non Existing Post Returns 404
    [Tags]    regression
    ${response}=    Get Post By Id    9999    expected_status=404
    Status Code Should Be    ${response}    404
