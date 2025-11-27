*** Settings ***
Library    SeleniumLibrary
Resource    ../variables.robot
Resource    ../keywords/inventorypage_keywords.robot
Resource    ../keywords/productpage_keywords.robot

*** Variables ***
${PRODUCT_NAME_IN_CART}    xpath=//div[@class = 'inventory_item_name']
${PRODUCT_PRICE_IN_CART}    xpath=//div[@class = 'inventory_item_price']


*** Keywords ***

Reset Product List
    [Documentation]    Method to reset the list value to empty after each testcase is executed.
    @{PRODUCT_NAME_LIST} =    Create List
    @{PRICE_LIST} =    Create List
    Set Suite Variable    @{PRODUCT_NAME_LIST}
    Set Suite Variable    @{PRICE_LIST}
    Log    The Product List is set to empty successfully

Reset State
    [Documentation]    Reset the app and the product list
    Reset App
    Validate app reset
    Reset Product List

Validate Product List
    [Documentation]    Verifying the product name and price
    [Arguments]    ${PAGE_TITLE_ELEMENT}
    Wait Until Element Is Enabled    ${PAGE_TITLE_ELEMENT}

    #Get the product list from cart and validate
    ${PRODUCTS} =    Get WebElements    ${PRODUCT_NAME_IN_CART}
    @{ACTUAL_PRODUCT_LIST} =    Create List

    FOR    ${PRODUCT}    IN    @{PRODUCTS}
        ${ACTUAL_PRODUCT_NAME} =    Get Text    ${PRODUCT}
        Append To List    ${ACTUAL_PRODUCT_LIST}    ${ACTUAL_PRODUCT_NAME}
    END
    Log    Expected Product Names: ${PRODUCT_NAME_LIST}
    Log    Actual Product Names: ${ACTUAL_PRODUCT_LIST}
    Lists Should Be Equal    ${ACTUAL_PRODUCT_LIST}    ${PRODUCT_NAME_LIST}

    #Get the price list from cart and validate
    ${PRICES} =    Get WebElements    ${PRODUCT_PRICE_IN_CART}
    @{ACTUAL_PRICE_LIST} =    Create List

    FOR    ${PRICE}    IN    @{PRICES}
        ${ACTUAL_PRODUCT_PRICE} =    Get Text    ${PRICE}
        Append To List    ${ACTUAL_PRICE_LIST}    ${ACTUAL_PRODUCT_PRICE}
    END
    Log    Expected Product Prices: ${PRICE_LIST}
    Log    Actual Product Prices: ${ACTUAL_PRICE_LIST}

    Capture Page Screenshot
    Lists Should Be Equal    ${ACTUAL_PRICE_LIST}    ${PRICE_LIST}

Select Products And Validate
    [Documentation]    Select multiple products and validate their name and price
    Verify Inventory Page Loaded
    FOR    ${i}    IN RANGE    1    5
        Select Product    ${i}
        Validate Individual Product Details    ${i}
    END
    Log    Multiple products are added to cart after verifying their name and price



