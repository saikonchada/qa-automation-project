*** Settings ***
Resource    ../Resources/APIKeywords.robot

*** Test Cases ***
Smoke_Application_Health
    ${r}=    Get API    /health
    Should Be Equal As Integers    ${r}[status]    200
