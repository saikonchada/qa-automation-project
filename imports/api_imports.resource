*** Settings ***
Documentation     All imports needed by API test files.
Variables         ../config/qa_env.py
Library           ../libraries/CustomUtils.py
Resource          ../keywords/api/api_keywords.resource
Resource          ../variables/api_endpoints.resource
