*** Settings ***
Library    SeleniumLibrary
Library    Collections
Resource    ../variables.robot

*** Variables ***
${CHECKOUT_PAGE_TITLE}    xpath=//span[text()= 'Checkout: Your Information']
${FIRST_NAME_INPUT_FIELD}    xpath=//input[@id = 'first-name']
${LAST_NAME_INPUT_FIELD}    xpath=//input[@id = 'last-name']
${POSTAL_CODE_INPUT_FIELD}    xpath=//input[@id = 'postal-code']
${CONTINUE_BUTTON}    xpath=//input[@id = 'continue']

${CHECKOUT_OVERVIEW_TITLE}    xpath=//span[text() = 'Checkout: Overview']
${FINISH_BUTTON}    xpath=//button[@id= 'finish']
${ORDER_CONFIRMATION_MESSAGE}    xpath=//h2[@class = 'complete-header']

*** Keywords ***
Enter Your Information
    [Documentation]    Method to fill in the user information in Checkout page
    Wait Until Element Is Visible    ${CHECKOUT_PAGE_TITLE}
    Element Should Be Visible    ${CHECKOUT_PAGE_TITLE}
    Log    Checkout page is loaded

    Input Text    ${FIRST_NAME_INPUT_FIELD}    ${USER_FIRSTNAME}
    Input Text    ${LAST_NAME_INPUT_FIELD}    ${USER_LASTNAME}
    Input Text    ${POSTAL_CODE_INPUT_FIELD}    ${USER_POSTAL_CODE}
    Click Element    ${CONTINUE_BUTTON}
    Capture Page Screenshot
    Log    User info is filled in successfully

Click On Finish Button
    [Documentation]    Clicking on Finish button in Checkout Overview
    Click Element    ${FINISH_BUTTON}
    Capture Page Screenshot

Validate Order Confirmation Message
    [Documentation]    Method to validate the Order Confirmation Message
    Element Text Should Be    ${ORDER_CONFIRMATION_MESSAGE}    ${ORDER_CONFIRMATION_TEXT}
    Capture Page Screenshot
    Log    Order finished successfully