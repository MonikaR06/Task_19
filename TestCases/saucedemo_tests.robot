
*** Settings ***
Library           SeleniumLibrary
Resource          ../Resources/keywords.robot
Suite Teardown    Close All Browsers

*** Test Cases ***
Verify Login Functionality
    [Documentation]    Verify successful login and logout
    Open Application
    Login
    Verify Login
    Logout
