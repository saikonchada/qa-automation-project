*** Settings ***
Library           RequestsLibrary
Library           Collections
Resource          ../../variables/api_endpoints.resource

*** Keywords ***
Create API Session
    Create Session    ${API_ALIAS}    ${API_BASE_URL}    verify=${True}

Get Post By Id
    [Arguments]    ${post_id}    ${expected_status}=200
    ${response}=    GET On Session    ${API_ALIAS}    ${ENDPOINT_POSTS}/${post_id}    expected_status=${expected_status}
    RETURN    ${response}

Get All Posts
    ${response}=    GET On Session    ${API_ALIAS}    ${ENDPOINT_POSTS}
    RETURN    ${response}

Create Post
    [Arguments]    ${title}    ${body}    ${user_id}=1
    ${payload}=     Create Dictionary    title=${title}    body=${body}    userId=${user_id}
    ${response}=    POST On Session    ${API_ALIAS}    ${ENDPOINT_POSTS}    json=${payload}    expected_status=201
    RETURN    ${response}

Delete Post
    [Arguments]    ${post_id}
    ${response}=    DELETE On Session    ${API_ALIAS}    ${ENDPOINT_POSTS}/${post_id}
    RETURN    ${response}

Status Code Should Be
    [Arguments]    ${response}    ${expected}
    Should Be Equal As Integers    ${response.status_code}    ${expected}
