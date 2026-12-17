*** Settings ***
Documentation     The Dynamic Catalog pages: lazy load, spinner and slider.
Resource          ../resources/common.resource

*** Variables ***
${LAZY_NAMES}       [data-test^="lazy-load-item-"][data-test$="-name"]
${SPINNER}          css:[data-test="dynamic-catalog-spinner"]
${SPINNER_NAMES}    [data-test^="spinner-item-"][data-test$="-name"]
${SLIDE_NAME}       [data-test="dynamic-catalog-slider-item-name"]

*** Keywords ***
Count Lazy Products
    Wait Until Element Is Visible    css:${LAZY_NAMES}
    ${names}=    Get Texts    ${LAZY_NAMES}
    ${count}=    Get Length    ${names}
    RETURN    ${count}

Scroll To Bottom
    Execute Javascript    window.scrollTo(0, document.body.scrollHeight)

More Lazy Products Should Load
    [Arguments]    ${before}
    Wait Until Keyword Succeeds    ${CHECK_TIMEOUT}    200ms    Lazy Products Should Be More Than    ${before}

Lazy Products Should Be More Than
    [Arguments]    ${before}
    ${count}=    Count Lazy Products
    Should Be True    ${count} > ${before}

Spinner Should Be Shown
    Element Should Be Shown    ${SPINNER}

Spinner Should Go Away
    Element Should Be Gone    ${SPINNER}    timeout=10s

Spinner Products Should Be
    [Arguments]    ${number}
    Count Should Be    ${SPINNER_NAMES}    ${number}

Slider Dot Should Open
    [Documentation]    Dots are numbered from 1, as the user sees them.
    [Arguments]    ${number}    ${product}
    # The slider also moves by itself, so a slide change can land right after the click.
    # The total time limit is shorter than the slider needs to reach the fifth slide alone.
    Wait Until Keyword Succeeds    4s    0s    Click Dot And Check Slide    ${number}    ${product}

Click Dot And Check Slide
    [Arguments]    ${number}    ${product}
    ${index}=    Evaluate    int($number) - 1
    Click When Ready    css:[data-test="dynamic-catalog-slider-dot-${index}"]
    Texts Should Be    ${SLIDE_NAME}    ${product}    timeout=1s

Get Slide Name
    Wait Until Element Is Visible    css:${SLIDE_NAME}
    ${names}=    Get Texts    ${SLIDE_NAME}
    RETURN    ${names}[0]

Slide Should Change From
    [Arguments]    ${product}
    Wait Until Keyword Succeeds    10s    200ms    Slide Should Not Be    ${product}

Slide Should Not Be
    [Arguments]    ${product}
    ${current}=    Get Slide Name
    Should Not Be Equal    ${current}    ${product}
