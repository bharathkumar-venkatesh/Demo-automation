*** Settings ***
Documentation     Login And Access
Resource          ../pages/login_page.resource
Resource          ../pages/header_footer.resource
Resource          ../pages/inventory_page.resource
Test Setup        Open Login Page
Test Teardown     Close Browser After Test

*** Test Cases ***
LOGIN-01 Verify Login With Valid Credentials
    Log Step    Log in as ${STANDARD_USER}
    Log In And Wait For Products    ${STANDARD_USER}
    Log Step    Check that the Products page opens
    Page Title Should Be    Products
    Log Step    Check that six products are shown
    Product Count Should Be    6

LOGIN-02 Verify Login Is Refused For Locked Out User
    Login Should Be Refused    ${LOCKED_OUT_USER}    ${PASSWORD}    Epic sadface: Sorry, this user has been locked out.

LOGIN-03 Verify Login Is Refused With Wrong Password
    Login Should Be Refused    ${STANDARD_USER}    wrong_password    Epic sadface: Username and password do not match any user in this service

LOGIN-04 Verify Login Is Refused For Unknown User
    Login Should Be Refused    unknown_user    ${PASSWORD}    Epic sadface: Username and password do not match any user in this service

LOGIN-05 Verify Login Is Refused Without Username
    Login Should Be Refused    ${EMPTY}    ${PASSWORD}    Epic sadface: Username is required

LOGIN-06 Verify Login Is Refused Without Password
    Login Should Be Refused    ${STANDARD_USER}    ${EMPTY}    Epic sadface: Password is required

LOGIN-07 Verify Login Is Refused With Empty Form
    Login Should Be Refused    ${EMPTY}    ${EMPTY}    Epic sadface: Username is required

LOGIN-08 Verify Login Error Can Be Closed
    Log Step    Submit the empty login form
    Log In    ${EMPTY}    ${EMPTY}
    Log Step    Check that an error is shown
    Login Error Should Be    Epic sadface: Username is required
    Log Step    Close the error
    Close Login Error
    Log Step    Check that the error is gone
    Login Error Should Be Gone

LOGIN-09 Verify Password Is Masked
    Log Step    Check that the password field hides its text
    Password Should Be Masked

LOGIN-10 Verify Logout Returns To Login Page
    Log Step    Log in as ${STANDARD_USER}
    Log In And Wait For Products    ${STANDARD_USER}
    Log Step    Log out from the menu
    Log Out
    Log Step    Check that the login page is open
    Login Page Should Be Open

LOGIN-11 Verify Back Button After Logout Does Not Open Products
    Log Step    Log in as ${STANDARD_USER}
    Log In And Wait For Products    ${STANDARD_USER}
    Log Step    Log out from the menu
    Log Out
    Login Page Should Be Open
    Log Step    Press the browser Back button
    Go Back
    Log Step    Check that access is refused
    Login Error Should Be    Epic sadface: You can only access '/inventory.html' when you are logged in.
    Log Step    Check that no products are shown
    Product Count Should Be    0

LOGIN-12 Verify Protected Pages Need Login
    FOR    ${path}    IN    @{PROTECTED_PAGES}
        Log Step    Open ${path} without logging in and check that access is refused
        Open Shop Page    ${path}
        Login Error Should Be    Epic sadface: You can only access '${path}' when you are logged in.
    END

*** Keywords ***
Login Should Be Refused
    [Arguments]    ${username}    ${password}    ${message}
    Log Step    Try to log in with username "${username}" and password "${password}"
    Log In    ${username}    ${password}
    Log Step    Check the error message: ${message}
    Login Error Should Be    ${message}
    Log Step    Check that the login page is still open
    Login Page Should Be Open
