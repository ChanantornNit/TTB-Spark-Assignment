*** Keywords ***

Send Get Request To Destination
    [Arguments]    ${Base_Url}
    ${response}=    GET    ${Base_Url}/users/${User_Id}
    Status Should Be    200    response=${response}
    Log    ✓ GET request sent successfully with status code 200
    [Return]    ${response}

Send Get Request To Destination With Invalid User
    [Arguments]    ${Base_Url}    ${User_Id}
    ${response}=    GET    ${Base_Url}/users/${User_Id}    expected_status=404
    Log    ✓ GET request sent to invalid user ID: ${User_Id}
    [Return]    ${response}

Verify That Response With Correct User Data
    [Arguments]    ${response}
    
    ${response_json}=    Set Variable    ${response.json()}
    ${user_data}=    Get From Dictionary    ${response_json}    data
    
    ${id}=    Get From Dictionary    ${user_data}    id
    ${id_str}=    Convert To String    ${id}
    Should Be Equal As Strings    ${id_str}    12
    
    ${email}=    Get From Dictionary    ${user_data}    email
    Should Be Equal As Strings    ${email}    rachel.howell@reqres.in
    
    ${first_name}=    Get From Dictionary    ${user_data}    first_name
    Should Be Equal As Strings    ${first_name}    Rachel
    
    ${last_name}=    Get From Dictionary    ${user_data}    last_name
    Should Be Equal As Strings    ${last_name}    Howell
    
    ${avatar}=    Get From Dictionary    ${user_data}    avatar
    Should Be Equal As Strings    ${avatar}    https://reqres.in/img/faces/12-image.jpg

Verify That Response Is Not Found
    [Arguments]    ${response}
    [Documentation]    Verify that response returns 404 or 401 with empty body
    
    # Verify status code is either 404 or 401
    ${status_code}=    Convert To String    ${response.status_code}
    
    ${is_404}=    Run Keyword And Return Status    Should Be Equal As Strings    ${status_code}    404
    ${is_401}=    Run Keyword And Return Status    Should Be Equal As Strings    ${status_code}    401
    
    Run Keyword If    ${is_404}    Log    ✓ Status code is 404 Not Found
    ...    ELSE IF    ${is_401}    Log    ✓ Status code is 401 Unauthorized (User not found)
    ...    ELSE    Fail    Expected status code 404 or 401, but got ${status_code}
    
    ${response_json}=    Set Variable    ${response.json()}
    ${json_length}=    Get Length    ${response_json}
    Should Be Equal As Numbers    ${json_length}    0
    Log    ✓ Response body is empty: ${response_json}