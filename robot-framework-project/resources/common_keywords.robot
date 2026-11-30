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