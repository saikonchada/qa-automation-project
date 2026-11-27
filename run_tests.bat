@echo off
call venv\Scripts\activate
if "%1"=="all" (
    robot --outputdir reports tests
) else (
    robot --outputdir reports --include %1 tests
)
