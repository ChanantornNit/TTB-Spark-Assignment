*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${Browser}
    Maximize Browser Window
    Set Selenium Speed    ${Delay}

Go To Login Page
    Go To    ${Url}
    Wait Until Page Contains Element    ${Username_Field}    timeout=10s

Verify Login Page Is Displayed
    Wait Until Page Contains Element    ${Username_Field}    timeout=10s
    Wait Until Page Contains Element    ${Password_Field}    timeout=10s
    Wait Until Page Contains Element    ${Title}    timeout=10s
    Wait Until Page Contains Element    ${Title_Description}    timeout=10s
    Wait Until Page Contains Element    ${Login_Button}    timeout=10s
    Log    ✓ Login page is displayed correctly

Input Username
    [Arguments]    ${Username}
    Wait Until Element Is Visible    ${Username_Field}    timeout=10s
    Input Text    ${Username_Field}    ${Username}
    Log    ✓ Username entered: ${Username}

Input Password
    [Arguments]    ${Password}
    Wait Until Element Is Visible    ${Password_Field}    timeout=10s
    Input Text    ${Password_Field}    ${Password}
    Log    ✓ Password entered

Click Login Button
    Wait Until Element Is Visible    ${Login_Button}    timeout=10s
    Click Button    ${Login_Button}
    Log    ✓ Login button clicked

Verify Login Message Is Displayed
    [Arguments]    ${Message_text}
    Wait Until Element Is Visible    ${Login_Message}    timeout=10s
    ${Message}=    Get Text    ${Login_Message}
    Should Contain    ${Message}    ${Message_text}
    Element Should Be Visible    ${Login_Message}
    Log    ✓ Success message displayed: ${Message}

Click Logout Button
    Wait Until Element Is Visible    ${LOGOUT_BUTTON}    timeout=10s
    Click Element    ${LOGOUT_BUTTON}
    Log    ✓ Logout button clicked

Verify Logout Message Is Displayed
    [Arguments]    ${Message_text}
    Wait Until Element Is Visible    ${Login_Message}    timeout=10s
    ${Message}=    Get Text    ${Login_Message}
    Should Contain    ${Message}    ${Message_text}
    Element Should Be Visible    ${Login_Message}
    Log    ✓ Success message displayed: ${Message}