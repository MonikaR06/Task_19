
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}         https://robotsparebinindustries.com/
${BROWSER}     Chrome
${USERNAME}    maria
${PASSWORD}    thoushallnotpass

*** Keywords ***
Open Application
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=username    timeout=15s

Login
    Input Text    id=username    ${USERNAME}
    Input Password    id=password    ${PASSWORD}
    Click Button    xpath=//form//button[@type='submit']
    Sleep    3s
    Capture Page Screenshot    login_result.png
    Log    Current URL: ${URL}


Verify Login
    Wait Until Element Is Visible    xpath=//*[@id="firstname"]    timeout=20s
    Page Should Contain Element    id=firstname


Logout
    Wait Until Element Is Visible    id=logout    timeout=15s
    Click Button    id=logout
    Wait Until Element Is Visible    id=username    timeout=15s

