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