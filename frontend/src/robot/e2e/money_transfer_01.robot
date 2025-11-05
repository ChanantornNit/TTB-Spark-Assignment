*** Settings ***
Documentation     Test Suite for the Money Transfer feature.
...               This suite validates the different transfer flows (Own Account,
...               Other Account, PromptPay) based on the provided workflow diagram.
...
...               Test Cases cover:
...               - TC-001: Successful 'Transfer to Own Account'
...               - TC-002: Failed 'Transfer to Own Account' (Review Screen Error)
...               - TC-004: Failed 'Transfer to Other Account' (Inline Validation Error)
...               - TC-005: Successful 'Transfer to PromptPay'

Library           AppiumLibrary
Resource           ../../resources/page_objects/transfer_keyword_01.robot

*** Variables ***
${VALID_AMOUNT}           100.00
${INVALID_AMOUNT}         0.00000000
${VALID_CITIZEN_ID}       1122334455667
${VALID_MOBILE}       0812345678
${INVALID_CITIZEN_ID}     0123456789
${INSUFFICIENT_FUNDS_AMOUNT}    99999999.00
${APP_HOME_INDICATOR}     id:home_dashboard_element
${TRANSFER_COMPLETED_TEXT}    Transaction is completed

*** Test Cases ***
TC-001 Successful Transfer to Own Account
    [Tags]    Smoke    HappyPath    OwnAccount
    Given User is on the Home Screen
    When User selects transfer method "Transfer to Own Account"
    And User selects "From" and "To" accounts and enters amount "${VALID_AMOUNT}"
    And User confirms the transaction on the Review screen
    Then The system should display the "Completed Screen"

TC-002 Failed Transfer to Own Account
    [Tags]    Negative    ErrorHandling    OwnAccount
    Given User is on the Home Screen
    When User selects transfer method "Transfer to Own Account"
    And User selects "From" and "To" accounts and enters amount "${INSUFFICIENT_FUNDS_AMOUNT}"
    And User confirms the transaction on the Review screen
    Then The system should display a "bottom sheet error message"

TC-003 Successful Transfer to Own Account - Boundary Amount
    [Tags]    Boundary    OwnAccount
    Given User is on the Home Screen
    When User selects transfer method "Transfer to Own Account"
    And User selects "From" and "To" accounts and enters amount "0.01"
    And User confirms the transaction on the Review screen
    Then The system should display the "Completed Screen"

TC-004 Successful Transfer to Own Account - Large Amount
    [Tags]    Stress    OwnAccount
    Given User is on the Home Screen
    When User selects transfer method "Transfer to Own Account"
    And User selects "From" and "To" accounts and enters amount "1000000.00"
    And User confirms the transaction on the Review screen
    Then The system should display the "Completed Screen"

TC-005 Successful Transfer to Other Account
    [Tags]    Smoke    HappyPath    OtherAccount
    Given User is on the Home Screen
    When User selects transfer method "Transfer to Other Account"
    And User selects "From" and "To" accounts and enters amount "${VALID_AMOUNT}"
    And User confirms the transaction on the Review screen
    Then The system should display the "Completed Screen"

TC-006 Failed Transfer to Other Account
    [Tags]    Negative    ErrorHandling    OtherAccount    Validation
    Given User is on the Home Screen
    When User selects transfer method "Transfer to Other Account"
    And User selects "From" and "To" accounts and enters amount "${INVALID_AMOUNT}"
    Then The system should display an "inline error message"
    And The system should not proceed to the Review screen

TC-007 Failed Transfer to Other Account - Non Selected Other Account
    [Tags]    Negative    Validation    OtherAccount
    Given User is on the Home Screen
    When User selects transfer method "Transfer to Other Account"
    And User selects "From" accounts and not select "To" account
    Then The system should display an "inline error message"
    And The system should not proceed to the Review screen

TC-008 Successful Transfer to Other Account - Boundary Amount
    [Tags]    Boundary    OtherAccount
    Given User is on the Home Screen
    When User selects transfer method "Transfer to Other Account"
    And User enters "Citizen ID" as "${VALID_CITIZEN_ID}" and amount "0.01"
    And User confirms the transaction on the Review screen
    Then The system should display the "Completed Screen"

TC-009 Successful Transfer to PromptPay With Citizen ID
    [Tags]    Smoke    HappyPath    PromptPay
    Given User is on the Home Screen
    When User selects transfer method "Transfer to PromptPay Citizen ID"
    And User enters "Citizen ID" as "${VALID_CITEN_ID}" and amount "${VALID_AMOUNT}"
    And User confirms the transaction on the Review screen
    Then The system should display the "Completed Screen"

TC-010 Successful Transfer to PromptPay With Mobile Phone
    [Tags]    Smoke    HappyPath    PromptPay
    Given User is on the Home Screen
    When User selects transfer method "Transfer to PromptPay Mobile Phone"
    And User enters "Mobile Phone" as "${VALID_MOBILE}" and amount "${VALID_AMOUNT}"
    And User confirms the transaction on the Review screen
    Then The system should display the "Completed Screen"

TC-011 Failed Transfer to PromptPay with Invalid Citizen ID
    [Tags]    Negative    ErrorHandling    PromptPay    Validation
    Given User is on the Home Screen
    When User selects transfer method "Transfer to PromptPay Citizen ID"
    And User enters "Citizen ID" as "${INVALID_CITIZEN_ID}" and amount "${VALID_AMOUNT}"
    Then The system should display an "inline error message"
    And The system should not proceed to the Review screen

TC-012 Failed Transfer to PromptPay with Insufficient Funds
    [Tags]    Negative    ErrorHandling    PromptPay
    Given User is on the Home Screen
    When User selects transfer method "Transfer to PromptPay Citizen ID"
    And User enters "Citizen ID" as "${VALID_CITIZEN_ID}" and amount "${INSUFFICIENT_FUNDS_AMOUNT}"
    And User confirms the transaction on the Review screen
    Then The system should display a "bottom sheet error message"

TC-013 Failed Transfer to PromptPay - Empty Citizen ID
    [Tags]    Negative    Validation    PromptPay
    Given User is on the Home Screen
    When User selects transfer method "Transfer to PromptPay (Citizen ID/Mobile Phone)"
    And User enters "Citizen ID" as "" and amount "${VALID_AMOUNT}"
    Then The system should display an "inline error message"
    And The system should not proceed to the Review screen

TC-014 Failed Transfer to PromptPay - Empty Amount
    [Tags]    Negative    Validation    PromptPay
    Given User is on the Home Screen
    When User selects transfer method "Transfer to PromptPay (Citizen ID/Mobile Phone)"
    And User enters "Citizen ID" as "${VALID_CITIZEN_ID}" and amount "${INVALID_AMOUNT}"
    Then The system should display an "inline error message"
    And The system should not proceed to the Review screen



