*** Settings ***
Library           DatabaseLibrary
Library           Collections
Library           ../../libraries/DBUtils.py
Resource          ../../variables/db_queries.resource

*** Keywords ***
Connect To Test Database
    Create Sample Database    ${DB_PATH}
    Connect To Database    ${DB_MODULE}    database=${DB_PATH}

Disconnect From Test Database
    Disconnect From Database

Get User Name By Id
    [Arguments]    ${user_id}
    ${rows}=    Query    ${QUERY_USER_NAME_BY_ID}    parameters=${{ (${user_id},) }}
    RETURN    ${rows}[0][0]

Get User Count By Status
    [Arguments]    ${status}
    ${rows}=    Query    ${QUERY_COUNT_BY_STATUS}    parameters=${{ ('${status}',) }}
    RETURN    ${rows}[0][0]

Total Users Should Be
    [Arguments]    ${expected_count}
    Check Row Count    ${QUERY_ALL_USERS}    ==    ${expected_count}
