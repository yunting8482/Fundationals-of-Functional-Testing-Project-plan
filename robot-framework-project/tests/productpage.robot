*** Settings ***
Resource        ../resources/common_keywords.robot
Resource        ../resources/variables.robot

Test Setup      Login To Swag Labs
Test Teardown       Close Browser

*** Test Cases ***

TC-10 Add Product to Cart
    [Documentation]     Verify that a product can be added to the shopping cart.

    Click Add To Cart
    Verify Product Added To Cart

TC-14 Checkout With Missing Information
    [Documentation]    Verify that checkout cannot continue when required information is missing.

    Click Add To Cart
    Open Shopping Cart
    Click Checkout
    Enter Empty Checkout Information
    Click Continue
    Verify First Name Required Error

TC-16 Complete Checkout
    [Documentation]    Verify that a user can complete the checkout process successfully.

    Click Add To Cart
    Open Shopping Cart
    Click Checkout
    Enter Checkout Information
    Click Continue
    Verify Checkout Overview
    Click Finish
    Verify Order Confirmation

TC-18 Verify Product Listing
    [Documentation]     Verify that six products are displayed on the Products page.

    Verify Product Listing