*** Settings ***
# Import RobotFramework Browser library
Library     Browser


*** Keywords ***
Open Login Page

# Open browser with Chronium, headless=False makes it visible
# Could add slowMo to add delay - may come useful !!
    New Browser  chromium       headless=False
    New Page        ${BASE_URL}

Enter Username
    Fill Text       id=user-name       ${USERNAME}

Enter Password
    Fill Text       id=password        ${PASSWORD}

Click Login Button
    Click           id=login-button

Enter Invalid Username
    Fill Text       id=user-name    ${INVALID_USER}

Enter Invalid Password
    Fill Text       id=password     ${INVALID_PASSWORD}

Enter Locked-Out Username
    Fill Text       id=user-name    ${LOCKED_OUT_USER}

Verify Invalid Login Error
    Get Text    css=.error-message-container    ==    Epic sadface: Username and password do not match any user in this service

Verify Locked-Out Error
    Get Text        css=.error-message-container        ==      Epic sadface: Sorry, this user has been locked out.

Login To Swag Labs
    Open Login Page
    Enter Username
    Enter Password
    Click Login Button

Verify Successful Login
    Get Text    css=.title    ==    Products
    ${product_count}=    Get Element Count    css=.inventory_item
    Should Be Equal As Integers    ${product_count}    6

Click Add To Cart
    Click    id=add-to-cart-sauce-labs-backpack

Verify Product Added To Cart
    Get Text    id=remove-sauce-labs-backpack    ==    Remove
    Get Text    css=.shopping_cart_badge    ==    1

Verify Product Listing
    Get Text    css=.title    ==    Products
    ${product_count}=    Get Element Count    css=.inventory_item
    Should Be Equal As Integers    ${product_count}    6

Open Shopping Cart
    Click    css=.shopping_cart_link

Click Checkout
    Click    id=checkout

Enter Empty Checkout Information
    Fill Text    id=first-name    ${EMPTY}
    Fill Text    id=last-name     ${EMPTY}
    Fill Text    id=postal-code   ${EMPTY}

Click Continue
    Click    id=continue

Verify First Name Required Error
    Get Text    css=[data-test="error"]    ==    Error: First Name is required

Enter Checkout Information
    Fill Text    id=first-name       ${FIRST_NAME}
    Fill Text    id=last-name        ${LAST_NAME}
    Fill Text    id=postal-code      ${POSTAL_CODE}

Verify Checkout Overview
    Get Text    css=.title    ==    Checkout: Overview
    Get Text    css=.inventory_item_name    ==    Sauce Labs Backpack
    ${total}=    Get Text    css=.summary_total_label
    Should Contain    ${total}    Total:

Click Finish
    Click    id=finish

Verify Order Confirmation
    Get Text    css=.complete-header    ==    Thank you for your order!