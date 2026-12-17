*** Settings ***
Documentation     Browser handling, step logging and checks shared by all page objects.
Library           SeleniumLibrary    timeout=10s
Library           OperatingSystem
Library           Collections
Resource          ../data/shop.resource

*** Variables ***
${BROWSER}          chrome
${HEADLESS}         ${True}
${CHECK_TIMEOUT}    5s

*** Keywords ***
Log Step
    [Documentation]    Logs one numbered test step to the console and to log.html.
    [Arguments]    ${message}
    ${number}=    Evaluate    $STEP_NUMBER + 1
    Set Test Variable    ${STEP_NUMBER}    ${number}
    ${id}=    Evaluate    $TEST_NAME.split()[0]
    Log    [${id}] Step ${number}: ${message}    console=True

Open Browser For Test
    [Documentation]    Opens a new browser with its own download folder.
    Set Test Variable    ${STEP_NUMBER}    ${0}
    ${id}=    Evaluate    $TEST_NAME.split()[0]
    ${folder}=    Join Path    ${OUTPUT_DIR}    downloads    ${id}
    Create Directory    ${folder}
    Empty Directory    ${folder}
    Set Test Variable    ${DOWNLOADS}    ${folder}
    ${prefs}=    Evaluate    {"download.default_directory": $folder, "profile.password_manager_leak_detection": False}
    ${options}=    Set Variable    add_argument("--window-size=1280,900");add_experimental_option("prefs", ${prefs})
    IF    ${HEADLESS}
        ${options}=    Set Variable    ${options};add_argument("--headless=new")
    END
    Open Browser    about:blank    ${BROWSER}    options=${options}

Close Browser After Test
    Close All Browsers

Click When Ready
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    Wait Until Element Is Enabled    ${locator}
    Click Element    ${locator}

Get Texts
    [Documentation]    Returns the text of every element that matches a CSS selector.
    [Arguments]    ${css}
    ${texts}=    Execute Javascript
    ...    return [...document.querySelectorAll(arguments[0])].map(e => e.textContent.trim())
    ...    ARGUMENTS    ${css}
    RETURN    ${texts}

Texts Should Be
    [Documentation]    Waits until the matching elements have exactly these texts, in this order.
    [Arguments]    ${css}    @{expected}    ${timeout}=${CHECK_TIMEOUT}
    Wait Until Keyword Succeeds    ${timeout}    200ms    Compare Texts    ${css}    ${expected}

Compare Texts
    [Arguments]    ${css}    ${expected}
    ${actual}=    Get Texts    ${css}
    Lists Should Be Equal    ${actual}    ${expected}    Check failed: ${actual} should be ${expected}    values=False

Count Should Be
    [Arguments]    ${css}    ${expected}
    Wait Until Keyword Succeeds    ${CHECK_TIMEOUT}    200ms    Compare Count    ${css}    ${expected}

Compare Count
    [Arguments]    ${css}    ${expected}
    ${texts}=    Get Texts    ${css}
    Length Should Be    ${texts}    ${expected}    Check failed: found ${texts}, expected ${expected} elements

Element Should Be Shown
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    ${CHECK_TIMEOUT}    Check failed: ${locator} is not shown

Element Should Be Gone
    [Arguments]    ${locator}    ${timeout}=${CHECK_TIMEOUT}
    Wait Until Element Is Not Visible    ${locator}    ${timeout}    Check failed: ${locator} is still shown

Known Defect Should Be Present
    [Documentation]    Runs a check for the correct behaviour. Passes while the check fails,
    ...    and fails once the defect is fixed. Any error other than a failed check is a real failure.
    [Arguments]    ${message}    ${check}    @{arguments}
    Log Step    Check known defect: ${message}
    Set Test Variable    ${CHECK_TIMEOUT}    2s
    ${status}    ${error}=    Run Keyword And Ignore Error    ${check}    @{arguments}
    IF    $status == 'PASS'
        Fail    This defect looks fixed, so turn this into a normal test: ${message}
    END
    Should Contain    ${error}    Check failed:    The check could not run: ${error}    values=False
    Set Test Message    Known defect: ${message}
