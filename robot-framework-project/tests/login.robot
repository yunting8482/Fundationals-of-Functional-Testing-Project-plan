*** Settings ***
Resource        ../resources/common_keywords.robot
Resource        ../resources/variables.robot

Test Setup     Open Login Page

*** Test Cases ***

TC-01 Successful Login
    [Documentation]    Verify that a user can successfully log in.
    Enter Username
    Enter Password
    Click Login Button

TC-04 Invalid Login
    [Documentation]     Verify that invalid credentials are rejected and appropriate error messages are displayed.
    # Scenario 1: Invalid username + valid password
    Enter Invalid Username
    Enter Password
    Click Login Button
    Verify Invalid Login Error

    # Scenario 2: Valid username + invalid password
    Enter Username
    Enter Invalid Password
    Click Login Button
    Verify Invalid Login Error

    # Scenario 3: Invalid username + invalid password (this is extra)
    Enter Invalid Username
    Enter Invalid Password
    Click Login Button
    Verify Invalid Login Error