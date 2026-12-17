*** Settings ***
Documentation     Each test describes the correct behaviour. It passes while the defect is present
...               and fails when the shop fixes it. SauceDemo breaks some users on purpose.
Library           DateTime
Resource          ../pages/login_page.resource
Resource          ../pages/header_footer.resource
Resource          ../pages/inventory_page.resource
Resource          ../pages/product_page.resource
Resource          ../pages/cart_page.resource
Resource          ../pages/checkout_page.resource
Test Setup        Open Login Page
Test Teardown     Close Browser After Test
Test Tags         known-defect

*** Test Cases ***
DEFECT-01 Verify Empty Cart Cannot Be Checked Out
    Log In For Defect    ${STANDARD_USER}
    Log Step    Open the empty cart
    Open Cart
    Log Step    Start the checkout
    Start Checkout
    Known Defect Should Be Present    an empty cart can be checked out    Checkout Form Should Stay Closed

DEFECT-02 Verify Reset App State Restores Add Buttons
    Log In For Defect    ${STANDARD_USER}
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Click Reset App State in the menu
    Reset App State
    Log Step    Check that the cart is empty
    Cart Icon Should Be Empty
    Known Defect Should Be Present    the button still says Remove after a reset    Add Button Should Be Shown    ${BACKPACK}

DEFECT-03 Verify Problem User Sees Correct Images
    Log In For Defect    ${PROBLEM_USER}
    Log Step    Check that six images are shown
    Count Should Be    ${PRODUCT_IMAGES}    6
    Known Defect Should Be Present    every product shows the same image    Different Images Should Be    6

DEFECT-04 Verify Problem User Can Sort Products
    Log In For Defect    ${PROBLEM_USER}
    Log Step    Sort by name, Z to A
    Sort Products By    Name (Z to A)
    Known Defect Should Be Present    sorting does not change the order    Product Names Should Be    @{NAMES_Z_TO_A}

DEFECT-05 Verify Problem User Opens Correct Product
    Log In For Defect    ${PROBLEM_USER}
    Log Step    Open ${BACKPACK} from its name
    Open Product    ${BACKPACK}
    Log Step    Check that the details page opens
    Details Page Should Be Open
    Known Defect Should Be Present    a different product opens    Details Name Should Be    ${BACKPACK}

DEFECT-06 Verify Problem User Can Add Every Product
    Log In For Defect    ${PROBLEM_USER}
    Log Step    Add ${BOLT_SHIRT} to the cart
    Add To Cart    ${BOLT_SHIRT}
    Known Defect Should Be Present    ${BOLT_SHIRT} is not added to the cart    Cart Icon Should Show    1

DEFECT-07 Verify Problem User Can Enter Checkout Details
    Log In For Defect    ${PROBLEM_USER}
    Continue Checkout With Backpack
    Known Defect Should Be Present    the last name cannot be entered    Page Title Should Be    Checkout: Overview

DEFECT-08 Verify Slow User Logs In Within Three Seconds
    ${start}=    Get Current Date    result_format=epoch
    Log In For Defect    ${SLOW_USER}
    Log Step    Wait for the Products page to open
    Page Title Should Be    Products    timeout=20s
    ${end}=    Get Current Date    result_format=epoch
    ${seconds}=    Evaluate    round($end - $start, 1)
    Known Defect Should Be Present    login took ${seconds} seconds    Login Time Should Be Under    3    ${seconds}

DEFECT-09 Verify Error User Can Sort Products
    Log In For Defect    ${ERROR_USER}
    Log Step    Sort by name, Z to A
    Sort Products By    Name (Z to A)
    Log Step    Close the alert that the shop shows
    Handle Alert    ACCEPT    5s
    Known Defect Should Be Present    sorting shows an alert and does not change the order    Product Names Should Be    @{NAMES_Z_TO_A}

DEFECT-10 Verify Error User Can Remove Product
    Log In For Defect    ${ERROR_USER}
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Check that the cart icon shows 1
    Cart Icon Should Show    1
    Log Step    Remove ${BACKPACK}
    Remove From Products Page    ${BACKPACK}
    Known Defect Should Be Present    the product stays in the cart    Cart Icon Should Be Empty

DEFECT-11 Verify Error User Can Finish Order
    Log In For Defect    ${ERROR_USER}
    Continue Checkout With Backpack
    Log Step    Finish the order
    Finish Order
    Known Defect Should Be Present    the order is never completed    Thank You Message Should Be Shown

DEFECT-12 Verify Visual User Sees Correct Prices
    Log In For Defect    ${VISUAL_USER}
    Log Step    Check that six products are shown
    Product Count Should Be    6
    Known Defect Should Be Present    the prices are wrong    Product Prices Should Be    @{PRICES_A_TO_Z}

*** Keywords ***
Log In For Defect
    [Arguments]    ${username}
    Log Step    Log in as ${username}
    Log In And Wait For Products    ${username}    timeout=20s

Continue Checkout With Backpack
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Open the cart
    Open Cart
    Log Step    Start the checkout
    Start Checkout
    Log Step    Enter the customer details and continue
    Enter Customer Details    @{CUSTOMER}

Checkout Form Should Stay Closed
    ${opened}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CHECKOUT_FIRST_NAME}    ${CHECK_TIMEOUT}
    Should Not Be True    ${opened}    Check failed: the checkout form opened

Login Time Should Be Under
    [Arguments]    ${limit}    ${seconds}
    Should Be True    ${seconds} < ${limit}    Check failed: login took ${seconds} seconds, the limit is ${limit}
