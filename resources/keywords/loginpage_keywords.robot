*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Resource    ../variables.robot
Resource    inventorypage_keywords.robot
Resource    productpage_keywords.robot

*** Variables ***

${SWAG_LAB_TITLE}    xpath=//div[@class = 'login_logo']
${USERNAME_INPUT}    xpath=//input[@id= 'user-name']
${PASSWORD_INPUT}    xpath=//input[@id= 'password']
${LOGIN_BUTTON}    xpath=//input[@id= 'login-button']
${LOGIN_ERROR}    xpath=//h3[@data-test = 'error']

*** Keywords ***
Open Web Page
    [Documentation]    Launch browser and open Swaglabs URL
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${LOGIN_BUTTON}
    Log    Swaglabs app launched successfully

Verify Home Page Is Loaded
    [Documentation]    Verify the home page is loaded
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    5s
    Log    Sawglabs home page is loaded

Perform Login
    [Documentation]    Login with given username and password
    [Arguments]    ${username}    ${password}
    Open Web Page
    Verify Home Page is Loaded
    Input Text    ${USERNAME_INPUT}    ${username}
    Input Password    ${PASSWORD_INPUT}    ${password}
    Click Button    ${LOGIN_BUTTON}
    Log    Login to Swaglabs using given username and password
    Capture Page Screenshot

Validate error message
    [Documentation]    Vaidating the login error message
    [Arguments]    ${expected_message}
    Wait Until Element Is Visible    ${LOGIN_ERROR}
    Element Text Should Be    ${LOGIN_ERROR}    ${expected_message}
    Log    Validating the login error message
    Capture Page Screenshot

Login with invalid credentials
    [Documentation]    Vaidating error message for invalid login
    [Arguments]    ${username}    ${password}    ${expected_message}
    Perform Login    ${username}    ${password}
    Validate error message    ${expected_message}
    Log    Vaidating error message for invalid login
    Close Browser

Check Login Behaviour
    [Documentation]    Validate the login behaviour for predefined users
    [Arguments]    ${username}    ${expected_message}

    Perform Login    ${username}    ${PASSWORD}

    Log    Checking login behaviour for ${username}
    IF    '${username}' == 'locked_out_user'
        Validate error message    ${expected_message}

    ELSE IF    '${username}' == 'problem_user'
        Verify Wrong Image

    ELSE IF    '${username}' == 'performance_glitch_user'
        Select Product    1
        ${start_time} =    Get Time    epoch
        Go Back To Inventory Page
        Capture Page Screenshot
        Wait Until Element Is Visible    ${PRODUCTS_TITLE}
        Capture Page Screenshot
        ${end_time} =    Get Time    epoch
        ${time_elapsed} =    Evaluate    ${end_time}-${start_time}
        Log    Time taken to navigate back to Inventory page for Performance_glitch user: ${time_elapsed}
        Should Be True    ${time_elapsed} > 3

    ELSE IF    '${username}' == 'visual_user'
        Verify Visual Error
        Capture Page Screenshot

    ELSE IF    '${username}' == 'standard_user'
        Verify Inventory Page Loaded
        Capture Page Screenshot

    END
    Close Browser









