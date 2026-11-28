# QA Automation Project (Robot Framework)

## Folder rules
- tests/      : only test cases
- keywords/   : only keywords
- variables/  : only variables (locators, endpoints, queries)
- config/     : environment variables (QA, STAGE)
- test_data/  : test data files
- imports/    : only imports (Settings)
- libraries/  : Python custom keywords
- reports/    : generated reports

## Setup
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt

## Run
robot --outputdir reports tests
robot --outputdir reports tests\ui
robot --outputdir reports --include smoke tests
robot --outputdir reports --variablefile config\stage_env.py tests
Jenkins auto-run test
