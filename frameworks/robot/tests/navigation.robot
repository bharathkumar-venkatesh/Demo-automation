*** Settings ***
Documentation     Menu Footer And Dynamic Catalog
Resource          ../pages/login_page.resource
Resource          ../pages/header_footer.resource
Resource          ../pages/inventory_page.resource
Resource          ../pages/catalog_page.resource
Test Setup        Open Login Page And Log In
Test Teardown     Close Browser After Test

*** Test Cases ***
MENU-01 Verify Menu Opens And Closes
    Log Step    Open the menu
    Open Menu
    Log Step    Check that the menu is open
    Menu Should Be Open
    Log Step    Close the menu
    Close Menu
    Log Step    Check that the menu is closed
    Menu Should Be Closed

MENU-02 Verify All Items Link Opens Products
    Log Step    Open the cart
    Open Cart
    Log Step    Open the menu
    Open Menu
    Log Step    Click All Items
    Click All Items
    Log Step    Check that the Products page opens
    Page Title Should Be    Products

MENU-03 Verify About Link Address
    Log Step    Open the menu
    Open Menu
    Log Step    Check that About points to saucelabs.com
    About Link Should Point To    https://saucelabs.com/

MENU-04 Verify Reset App State Empties Cart
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Check that the cart icon shows 1
    Cart Icon Should Show    1
    Log Step    Click Reset App State in the menu
    Reset App State
    Log Step    Check that the cart is empty
    Cart Icon Should Be Empty

FOOTER-01 Verify Social Links And Copyright
    Log Step    Check the X link
    Social Link Should Point To    x    https://x.com/saucelabs
    Log Step    Check the Facebook link
    Social Link Should Point To    facebook    https://www.facebook.com/saucelabs
    Log Step    Check the LinkedIn link
    Social Link Should Point To    linkedin    https://www.linkedin.com/company/sauce-labs/
    Log Step    Check the copyright text
    Copyright Should Contain    Sauce Labs. All Rights Reserved.

CATALOG-01 Verify Lazy Load Shows More Products On Scroll
    Log Step    Open Dynamic Catalog, Lazy Load
    Open Catalog Page    lazy-load
    Log Step    Check that the Lazy Load page opens
    Page Title Should Be    Dynamic Catalog - Lazy Load
    Log Step    Count the products that are loaded
    ${before}=    Count Lazy Products
    Log Step    Scroll to the bottom of the page
    Scroll To Bottom
    Log Step    Check that more products are loaded
    More Lazy Products Should Load    ${before}

CATALOG-02 Verify Spinner Is Replaced By Products
    Log Step    Open Dynamic Catalog, Spinner
    Open Catalog Page    spinner
    Log Step    Check that the spinner is shown
    Spinner Should Be Shown
    Log Step    Check that the spinner goes away
    Spinner Should Go Away
    Log Step    Check that six products are shown
    Spinner Products Should Be    6

CATALOG-03 Verify Slider Dot Opens Its Slide
    Log Step    Open Dynamic Catalog, Slider
    Open Catalog Page    slider
    Log Step    Click the fifth dot and check that ${BACKPACK} is shown
    Slider Dot Should Open    5    ${BACKPACK}

CATALOG-04 Verify Slider Moves By Itself
    Log Step    Open Dynamic Catalog, Slider
    Open Catalog Page    slider
    Log Step    Read the product on the current slide
    ${first}=    Get Slide Name
    Log Step    Wait for the slide to change without a click
    Slide Should Change From    ${first}
