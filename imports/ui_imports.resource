*** Settings ***
Documentation     All imports needed by UI test files.
Variables         ../config/qa_env.py
Variables         ../test_data/login_data.json
Resource          ../keywords/ui/common_keywords.resource
Resource          ../keywords/ui/login_keywords.resource
Resource          ../keywords/ui/inventory_keywords.resource
Resource          ../keywords/ui/user_flows.resource
Resource          ../variables/locators/login_locators.resource
Resource          ../variables/locators/inventory_locators.resource
