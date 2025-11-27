*** Settings ***
Library    SeleniumLibrary
Library    Collections
Resource    ../variables.robot


*** Variables ***
${PRODUCTS_TITLE}    xpath=//span[@data-test = 'title' and text() = 'Products']
${SAME_PRODUCT_IMAGE}    xpath=//img[contains(@src , '/static/media/sl-404.168b1cce')]
${VISUAL_ERROR_CART_IMAGE}    xpath=//div[@class = 'shopping_cart_container visual_failure']
${BURGER_MENU_ICON}    xpath=//button[@id='react-burger-menu-btn']
${LOGOUT_MENU}    xpath=//a[@id='logout_sidebar_link']
${RESET_APP_STATE}    xpath=//a[@id = 'reset_sidebar_link']
${PRODUCT_NAME}    xpath=(//div[@class='inventory_item_name '])
${PRODUCT_PRICE}    xpath=(//div[@class='inventory_item_price'])
${CART_ID}    xpath=//a[@class = 'shopping_cart_link']
${PRODUCT_COUNT_IN_CART}    xpath=//span[@class = 'shopping_cart_badge']
${SORT_DROPDOWN}    xpath=//select[@class = 'product_sort_container']
@{SORT_LABELS}    Name (A to Z)    Name (Z to A)    Price (low to high)    Price (high to low)

*** Keywords ***
Verify Inventory Page Loaded
    [Documentation]    Verifying Inventory page is loaded
    Wait Until Page Contains Element    ${PRODUCTS_TITLE}
    Element Should Be Visible    ${PRODUCTS_TITLE}
    Log    Inventory page is loaded successfully

Verify Visual Error
    [Documentation]    Verfiy the location of cart
    Verify Inventory Page Loaded
    Element Should Be Visible    ${VISUAL_ERROR_CART_IMAGE}
    Log    The product images are same for problem_user

Verify Wrong Image
    [Documentation]    Verifying the product image
    Verify Inventory Page Loaded
    Wait Until Page Contains Element    ${SAME_PRODUCT_IMAGE}
    Element Should Be Visible    ${SAME_PRODUCT_IMAGE}
    ${count}=    Get Element Count    ${SAME_PRODUCT_IMAGE}
    Should Be True    ${count} > 1
    Capture Page Screenshot
    Log    Verifying the product image

Select Product
    [Documentation]    Selecting the first product from Inventory
    [Arguments]    ${index}
    ${DYNAMIC_PRODUCT_ID} =    Set Variable    xpath=(//div[@class='inventory_item_name '])[${index}]
    Wait Until Element Is Visible    ${DYNAMIC_PRODUCT_ID}

    ${PRODUCT_NAME} =    Get Text   ${DYNAMIC_PRODUCT_ID}
    ${PRODUCT_PRICE} =    Get Text    xpath=(//div[@class='inventory_item_price'])[${index}]

    #@{PRODUCT_LIST} and @{PRICE_LIST} are updated with the products added to cart
    Append To List    ${PRICE_LIST}    ${PRODUCT_PRICE}
    Append To List    ${PRODUCT_NAME_LIST}    ${PRODUCT_NAME}

    Click Element    ${DYNAMIC_PRODUCT_ID}
    Capture Page Screenshot
    Log    Selecting the first product from Inventory

Logout
    [Documentation]    Perform Logout
    Click Element    ${BURGER_MENU_ICON}
    Wait Until Page Contains Element    ${LOGOUT_MENU}
    Click Element    ${LOGOUT_MENU}
    Capture Page Screenshot
    Log    Performing logout

Reset App
    [Documentation]    Method to reset the application status
    Click Element    ${BURGER_MENU_ICON}
    Wait Until Element Is Visible    ${RESET_APP_STATE}
    Click Element    ${RESET_APP_STATE}
    Capture Page Screenshot
    Log    Performing app reset

Validate app reset
    [Documentation]    Method to validate app reset is success
    Element Should Not Be Visible    ${PRODUCT_COUNT_IN_CART}
    Capture Page Screenshot
    Log    The cart count is set back to empty after app reset

Verify cart icon
    [Documentation]    Verifying cart icon
    Verify Inventory Page Loaded
    Element Should Be Visible    ${CART_ID}
    Capture Page Screenshot
    Log    Validating the cart icon

Click On Cart
    [Documentation]    Clicking on cart icon
    Verify Inventory Page Loaded
    Click Element    ${CART_ID}
    Capture Page Screenshot
    Log    Clicking on cart success

Sort Products
    [Documentation]    Sort products in inventory page
    FOR    ${LABEL}    IN    @{SORT_LABELS}

        Select From List By Label    ${SORT_DROPDOWN}    ${LABEL}
        Capture Page Screenshot
        Log    Checking sort option: ${LABEL}

        # -------------------------
        # NAME SORTING
        # -------------------------
        IF    '${LABEL}' == 'Name (A to Z)' or '${LABEL}' == 'Name (Z to A)'
            @{PRODUCT_NAMES}=    Get WebElements    ${PRODUCT_NAME}
            @{ACTUAL_LIST}=      Create List

            FOR    ${i}    IN    @{PRODUCT_NAMES}
                ${NAME}=    Get Text    ${i}
                Append To List    ${ACTUAL_LIST}    ${NAME}
            END

            IF    '${LABEL}' == 'Name (A to Z)'
                ${EXPECTED_LIST}=    Evaluate    sorted($ACTUAL_LIST)
            ELSE
                ${EXPECTED_LIST}=    Evaluate    sorted($ACTUAL_LIST, reverse=True)
            END

            Lists Should Be Equal    ${ACTUAL_LIST}    ${EXPECTED_LIST}
            Log    Name sorting verified for ${LABEL}

        # -------------------------
        # PRICE SORTING
        # -------------------------
        ELSE IF    '${LABEL}' == 'Price (low to high)' or '${LABEL}' == 'Price (high to low)'
            @{PRODUCT_PRICES}=    Get WebElements    ${PRODUCT_PRICE}
            @{ACTUAL_PRICE_LIST}=    Create List

            FOR    ${i}    IN    @{PRODUCT_PRICES}
                ${PRICE_TXT}=    Get Text    ${i}
                Append To List    ${ACTUAL_PRICE_LIST}    ${PRICE_TXT}
            END

            # Convert "$29.99" → 29.99 float
            ${numeric_list}=    Evaluate    [float(p.replace('$','')) for p in $ACTUAL_PRICE_LIST]

            IF    '${LABEL}' == 'Price (low to high)'
                ${EXPECTED_PRICE_LIST}=    Evaluate    sorted($numeric_list)
            ELSE
                ${EXPECTED_PRICE_LIST}=    Evaluate    sorted($numeric_list, reverse=True)
            END

            Lists Should Be Equal    ${numeric_list}    ${EXPECTED_PRICE_LIST}
            Log    Price sorting verified for ${LABEL}

        ELSE
            Log    Unknown sort option: ${LABEL}
        END

        Capture Page Screenshot

    END








