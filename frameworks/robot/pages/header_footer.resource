*** Settings ***
Documentation     The title, cart icon, side menu and footer shared by every page after login.
Resource          ../resources/common.resource

*** Variables ***
${PAGE_TITLE}         [data-test="title"]
${CART_LINK}          css:[data-test="shopping-cart-link"]
${CART_BADGE}         [data-test="shopping-cart-badge"]
${MENU}               css:.bm-menu-wrap
${MENU_OPEN}          id:react-burger-menu-btn
${MENU_CLOSE}         id:react-burger-cross-btn
${MENU_ALL_ITEMS}     css:[data-test="inventory-sidebar-link"]
${MENU_CATALOG}       css:[data-test="dynamic-catalog-sidebar-link"]
${MENU_ABOUT}         css:[data-test="about-sidebar-link"]
${MENU_LOGOUT}        css:[data-test="logout-sidebar-link"]
${MENU_RESET}         css:[data-test="reset-sidebar-link"]
${COPYRIGHT}          css:[data-test="footer-copy"]

*** Keywords ***
Page Title Should Be
    [Arguments]    ${title}    ${timeout}=${CHECK_TIMEOUT}
    Texts Should Be    ${PAGE_TITLE}    ${title}    timeout=${timeout}

Open Cart
    Click When Ready    ${CART_LINK}
    Page Title Should Be    Your Cart

Cart Icon Should Show
    [Arguments]    ${number}
    Texts Should Be    ${CART_BADGE}    ${number}

Cart Icon Should Be Empty
    Element Should Be Gone    css:${CART_BADGE}

Open Menu
    Click When Ready    ${MENU_OPEN}
    # The menu slides in. Clicking a link before it stops can miss.
    Wait For Condition
    ...    const menu = document.querySelector(".bm-menu-wrap"); return menu.getAttribute("aria-hidden") === "false" && menu.getBoundingClientRect().left === 0
    ...    error=Check failed: the menu did not open

Close Menu
    Click When Ready    ${MENU_CLOSE}

Menu Should Be Open
    Element Attribute Value Should Be    ${MENU}    aria-hidden    false

Menu Should Be Closed
    Wait Until Keyword Succeeds    ${CHECK_TIMEOUT}    200ms
    ...    Element Attribute Value Should Be    ${MENU}    aria-hidden    true

Click All Items
    Click When Ready    ${MENU_ALL_ITEMS}

Log Out
    Open Menu
    Click When Ready    ${MENU_LOGOUT}

Reset App State
    Open Menu
    Click When Ready    ${MENU_RESET}

Open Catalog Page
    [Documentation]    Page is lazy-load, spinner or slider.
    [Arguments]    ${page}
    Open Menu
    Click When Ready    ${MENU_CATALOG}
    Click When Ready    css:[data-test="dynamic-catalog-${page}-link"]

About Link Should Point To
    [Arguments]    ${address}
    Element Attribute Value Should Be    ${MENU_ABOUT}    href    ${address}

Social Link Should Point To
    [Documentation]    Name is x, facebook or linkedin.
    [Arguments]    ${name}    ${address}
    Wait Until Page Contains Element    css:[data-test="social-${name}"]
    Element Attribute Value Should Be    css:[data-test="social-${name}"]    href    ${address}

Copyright Should Contain
    [Arguments]    ${text}
    Wait Until Element Contains    ${COPYRIGHT}    ${text}
