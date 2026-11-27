*** Settings ***
Resource          common_keywords.resource
Resource          login_keywords.resource
Resource          inventory_keywords.resource

*** Keywords ***
Login As Valid User
    Open Application
    Login With Credentials    ${valid_user}[username]    ${valid_user}[password]
    Inventory Page Should Be Open
