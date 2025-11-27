*** Settings ***
Resource    ../resources/keywords/inventorypage_keywords.robot
Resource    ../resources/keywords/loginpage_keywords.robot
Resource    ../resources/keywords/productpage_keywords.robot
Resource    ../resources/keywords/cartpage_keywords.robot
Resource    ../resources/keywords/checkoutpage_keywords.robot
Resource    ../resources/variables.robot
Resource    ../resources/keywords/common_keywords.robot

Test Setup    Perform Login    ${USERNAME}    ${PASSWORD}
Test Teardown    Reset State
Suite Teardown    Close All Browsers


*** Test Cases ***
TC4 Check cart icon visibility
    [Documentation]    Testcase To Check cart icon visibility
    Verify cart icon

TC5 Random selection of products and data extraction
    [Documentation]    Testcase to verify product selection
    Select Products And Validate


TC6 Add selected products to cart and validate
    [Documentation]    Adding products to cart and validate
    Select Products And Validate
    Click On Cart
    Validate Cart Badge Count

TC7 Validate product details inside the cart
    [Documentation]    Validate product details inside the cart
    Select Products And Validate
    Click On Cart
    Validate Product List    ${YOUR_CART_TITLE}

TC8 Complete checkout and validate order
    [Tags]    smoke
    [Documentation]    Complete checkout and validate order
    Select Products And Validate
    Click On Cart
    Click On Checkout Button
    Enter Your Information
    Validate Product List    ${CHECKOUT_OVERVIEW_TITLE}
    Click On Finish Button
    Validate Order Confirmation Message


TC9 Validate sorting functionality on the products page
    [Tags]    sanity
    [Documentation]    Validate sorting functionality on the products page
    Sort Products

TC10 Validate Reset App State functionality
    [Documentation]    Validate Individual Product DetailsReset App State functionality
    Select Products And Validate






