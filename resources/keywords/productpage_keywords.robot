*** Settings ***
Library    SeleniumLibrary
Library    Collections
Resource    ../variables.robot
#Resource    ../keywords/inventorypage_keywords.robot

*** Variables ***
${BACK_TO_INVENTORY}    xpath=//button[@id='back-to-products']
${INDIVIDUAL_PRODUCT_NAME}    xpath=//div[@data-test='inventory-item-name']
${INDIVIDUAL_PRODUCT_PRICE}    xpath=//div[@data-test='inventory-item-price']
${ADD_TO_CART_BUTTON}    xpath=//button[@id = 'add-to-cart']

*** Keywords ***
Go Back To Inventory Page
    [Documentation]    Going back to Inventory page
    Click Element    ${BACK_TO_INVENTORY}

Validate Individual Product Details
    [Documentation]    Validate the product name and price
    [Arguments]    ${index}
    Wait Until Page Contains Element    ${INDIVIDUAL_PRODUCT_NAME}
    ${LIST_INDEX} =    Evaluate    int(${index}) -1
    ${EXPECTED_PRODUCT_NAME} =    Get From List    ${PRODUCT_NAME_LIST}    ${LIST_INDEX}
    ${EXPECTED_PRODUCT_PRICE} =    Get From List    ${PRICE_LIST}    ${LIST_INDEX}
    Element Text Should Be    ${INDIVIDUAL_PRODUCT_NAME}    ${EXPECTED_PRODUCT_NAME}
    Element Text Should Be    ${INDIVIDUAL_PRODUCT_PRICE}    ${EXPECTED_PRODUCT_PRICE}
    Click Element    ${ADD_TO_CART_BUTTON}
    Capture Page Screenshot
    Click Element    ${BACK_TO_INVENTORY}
    Capture Page Screenshot
    Log    Validation of product name and price are success













