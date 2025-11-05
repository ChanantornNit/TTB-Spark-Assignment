*** Keywords ***
User is on the Home Screen
    Wait Until Page Contains Element    ${APP_HOME_INDICATOR}    timeout=10s
    Log    User is on Home Screen

User selects transfer method "${transfer_type}"
    [Arguments]    ${transfer_type}
    Click Element    xpath://Button[@text='${transfer_type}']
    Log    Selected transfer type: ${transfer_type}

User selects "From" and "To" accounts and enters amount "${amount}"
    [Arguments]    ${amount}
    Click Element    id:from_account_selector
    Click Element    id:account_1234
    Click Element    id:to_account_selector
    Click Element    id:account_5678
    Input Text     id:amount_field    ${amount}
    Click Element    id:next_button

User enters "Citizen ID" as "${citizen_id}" and amount "${amount}"
    [Arguments]    ${citizen_id}    ${amount}
    Wait Until Page Contains Element    id:citizen_id_field
    Input Text    id:citizen_id_field    ${citizen_id}
    Input Text    id:amount_field      ${amount}
    Click Element    id:next_button

User confirms the transaction on the Review screen
    Wait Until Page Contains    "Review to Confirm Transaction"    timeout=5s
    Click Element    id:confirm_button

The system should display the "Completed Screen"
    Wait Until Page Contains    ${TRANSFER_COMPLETED_TEXT}    timeout=10s

The system should display a "bottom sheet error message"
    Wait Until Page Contains Element    id:bottom_sheet_error_dialog    timeout=5s
    Element Should Be Visible    id:bottom_sheet_error_dialog

The system should display an "inline error message"
    Wait Until Page Contains Element    id:inline_error_message    timeout=5s
    Element Should Be Visible    id:inline_error_message

The system should not proceed to the Review screen
    Page Should Not Contain    "Review to Confirm Transaction"