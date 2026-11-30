*** Settings ***
Resource        ../resources/common_keywords.robot
Resource        ../resources/variables.robot

Test Setup     Open Login Page
Test Teardown       Close Browser

*** Test Cases ***

TC-01 Successful Login
    [Documentation]    Verify that a user can successfully log in.
    Enter Username
    Enter Password
    Click Login Button
    Verify Successful Login

TC-04a Invalid Login With Invalid Username
    [Documentation]     Verify that invalid credentials are rejected and appropriate error messages are displayed.
    # Scenario 1: Invalid username + valid password
    Enter Invalid Username
    Enter Password
    Click Login Button
    Verify Invalid Login Error

TC-04b Invalid Login With Invalid Password
    [Documentation]     Verify that invalid credentials are rejected and appropriate error messages are displayed.
    # Scenario 2: Valid username + invalid password
    Enter Username
    Enter Invalid Password
    Click Login Button
    Verify Invalid Login Error

TC-04c Invalid Login With Invalid Username And Invalid Password
    [Documentation]     Verify that invalid credentials are rejected and appropriate error messages are displayed.
    # Scenario 3: Invalid username + invalid password (this is extra)
    Enter Invalid Username
    Enter Invalid Password
    Click Login Button
    Verify Invalid Login Error

TC-03 – Locked-out User Cannot Log In
    [Documentation]     Verify that appropriate error message is displayed when login in with locked-out credentials .
    Enter Locked-Out Username
    Enter Password
    Click Login Button
    Verify Locked-Out Error