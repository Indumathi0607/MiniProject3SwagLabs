*** Settings ***
Resource    ../resources/keywords/inventorypage_keywords.robot
Resource    ../resources/keywords/loginpage_keywords.robot
Resource    ../resources/keywords/productpage_keywords.robot
Resource    ../resources/variables.robot

#Library    DataDriver    file=../data/test_data.csv    encoding=utf-8
#Test Template  Login with invalid credentials


*** Test Cases ***
TC1 Login with invalid credentials
    [Template]    Login with invalid credentials
    ${EMPTY}    ${EMPTY}    Epic sadface: Username is required
    invalid_username    ${EMPTY}    Epic sadface: Password is required
    ${EMPTY}    invalid_pwd    Epic sadface: Username is required
    standard_user    wrong_pwd    Epic sadface: Username and password do not match any user in this service

TC2 Login with various predefined users
    [Template]    Check Login Behaviour
    locked_out_user    Epic sadface: Sorry, this user has been locked out.
    problem_user    ${EMPTY}
    performance_glitch_user    ${EMPTY}
    visual_user    ${EMPTY}
    standard_user    ${EMPTY}

TC3 Validate logout functionality
    [Documentation]    Perform Logout
    Perform Login    ${USERNAME}    ${PASSWORD}
    Verify Inventory Page Loaded
    Logout
    Verify Home Page Is Loaded
    Capture Page Screenshot
    Close Browser





