*** Settings ***
Resource          ../resources/common.resource
Resource          header_footer.resource

*** Variables ***
${LOGIN_USERNAME}       css:[data-test="username"]
${LOGIN_PASSWORD}       css:[data-test="password"]
${LOGIN_BUTTON}         css:[data-test="login-button"]
${LOGIN_ERROR}          [data-test="error"]
${LOGIN_CLOSE_ERROR}    css:[data-test="error-button"]

*** Keywords ***
Open Login Page
    [Documentation]    Test setup. Starts the browser and opens the shop.
    Open Browser For Test
    Log Step    Open the shop login page
    Open Shop Page    /

Open Login Page And Log In
    [Documentation]    Test setup for tests that start on the Products page.
    Open Login Page
    Log Step    Log in as ${STANDARD_USER}
    Log In And Wait For Products    ${STANDARD_USER}

Open Shop Page
    [Arguments]    ${path}
    Go To    ${URL}${path}

Log In
    [Arguments]    ${username}    ${password}=${PASSWORD}
    Wait Until Element Is Visible    ${LOGIN_USERNAME}
    Input Text    ${LOGIN_USERNAME}    ${username}
    Input Password    ${LOGIN_PASSWORD}    ${password}
    Click Button    ${LOGIN_BUTTON}

Log In And Wait For Products
    [Documentation]    Use this when the login should work. The slow user needs a longer timeout.
    [Arguments]    ${username}    ${timeout}=10s
    Log In    ${username}
    Page Title Should Be    Products    timeout=${timeout}

Close Login Error
    Click When Ready    ${LOGIN_CLOSE_ERROR}

Login Error Should Be
    [Arguments]    ${message}
    Texts Should Be    ${LOGIN_ERROR}    ${message}

Login Error Should Be Gone
    Element Should Be Gone    css:${LOGIN_ERROR}

Login Page Should Be Open
    Element Should Be Shown    ${LOGIN_BUTTON}
    Location Should Be    ${URL}/

Password Should Be Masked
    Element Attribute Value Should Be    ${LOGIN_PASSWORD}    type    password
