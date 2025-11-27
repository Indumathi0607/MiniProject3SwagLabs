*** Settings ***
Library    SeleniumLibrary
Library    Collections
Resource    ../variables.robot

*** Variables ***
${YOUR_CART_TITLE}    xpath=//span[text() = 'Your Cart']
${PRODUCT_COUNT_IN_CART}    xpath=//span[@class = 'shopping_cart_badge']
${CHECKOUT_BUTTON}    xpath=//button[@id = 'checkout']


*** Keywords ***
Validate Cart Badge Count
    [Documentation]    Validating the cart badge shows 4
    Wait Until Page Contains Element    ${YOUR_CART_TITLE}
    Element Text Should Be    ${PRODUCT_COUNT_IN_CART}     4
    Capture Page Screenshot
    Log    The cart count is validated successfully


Click On Checkout Button
    [Documentation]    Click on Checkout button
    Click Element    ${CHECKOUT_BUTTON}
    Capture Page Screenshot
    Log    Proceeding to Your Information screen
