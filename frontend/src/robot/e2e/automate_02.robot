*** Settings ***
Documentation     Test login functionality on the-internet.herokuapp.com
Library           SeleniumLibrary
Resource           ../../resources/page_objects/login_page_02.robot
Resource           ../../resources/step_definitions/common_keyword.robot

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser
Test Setup        Go To Login Page
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot

*** Test Cases ***
Case_01: Login Success
    [Documentation]    To verify that users can login successfully when input a correct username and password.
    [Tags]    Login    Positive    Smoke
    
    # Step 1: Verify Login page is shown
    Verify Login Page Is Displayed
    
    # Step 2: Input username and password, then login
    Input Username    ${Username}
    Input Password    ${Password}
    Click Login Button
        
    # Expected Result 2: Verify login success message
    Verify Login Message Is Displayed    ${Expected_Login_Msg}
    
    # Step 3: Click Logout button
    Click Logout Button
    
    # Expected Result 3: Verify logout message and back to login page
    Verify Logout Message Is Displayed    ${Expected_Logout_Msg}
    Verify Login Page Is Displayed


Case_02: Login Failed - Password Incorrect
    [Documentation]    To verify that users can login unsuccessfully when they input a correct username but wrong password
    [Tags]    login    negative
    
    # Step 1: Verify Login page is shown
    Verify Login Page Is Displayed
    
    # Step 2: Input username and password, then login
    Input Username    ${Username}
    Input Password    ${Incorrect_Password}
    Click Login Button
        
    # Expected Result 2: Verify login error message
    Verify Login Message Is Displayed    ${Password_Msg_Err}


Case_03: Login Failed - Username not found
    [Documentation]    To verify that users can login unsuccessfully when they input a username but not existing in the system
    [Tags]    login    negative
    
    # Step 1: Verify Login page is shown
    Verify Login Page Is Displayed
    
    # Step 2: Input username and password, then login
    Input Username    ${Not_Exist_Username}
    Input Password    ${Password}
    Click Login Button
        
    # Expected Result 2: Verify login error message
    Verify Login Message Is Displayed    ${Username_Msg_Err}