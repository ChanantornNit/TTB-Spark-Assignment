*** Settings ***
Documentation     To verify get user profile api will return correct data when trying to get profile of existing user
Library           RequestsLibrary
Library           Collections
Library           String
Resource           ../../resources/step_definitions/api_keyword_03.robot

*** Variables ***
${Base_Url}       https://reqres.in/api
${User_Id}        12
${Invalid_User_Id}    1234

*** Test Cases ***
Case_01: Get User Profile Success
    [Documentation]    To verify get user profile api will return correct data when trying to get profile of existing user
    [Tags]    GET    Positive    Smoke
    ${response}=    Send Get Request To Destination    ${Base_Url}
    Verify That Response With Correct User Data    ${response}

Case_02: Get User Profile But User Not Found
    [Documentation]    To verify get user profile api will return 404 not found when trying to get profile of not existing user
    [Tags]    GET    Negative
    ${response}=    Send Get Request To Destination With Invalid User    ${Base_Url}    ${Invalid_User_Id}
    Verify That Response Is Not Found    ${response}
