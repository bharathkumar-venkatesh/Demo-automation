*** Settings ***
Documentation     Checkout
Resource          ../pages/login_page.resource
Resource          ../pages/header_footer.resource
Resource          ../pages/inventory_page.resource
Resource          ../pages/cart_page.resource
Resource          ../pages/checkout_page.resource
Test Setup        Open Cart With Backpack
Test Teardown     Close Browser After Test

*** Test Cases ***
CHECKOUT-01 Verify Order Can Be Completed
    Log Step    Start the checkout
    Start Checkout
    Log Step    Enter the customer details and continue
    Enter Customer Details    @{CUSTOMER}
    Log Step    Check that the total with tax is $32.39
    Total Should Be    $32.39
    Log Step    Finish the order
    Finish Order
    Log Step    Check that the Checkout: Complete! page opens
    Page Title Should Be    Checkout: Complete!
    Log Step    Check the thank you message
    Thank You Message Should Be Shown

CHECKOUT-02 Verify Totals For Several Products
    Log Step    Go back to the Products page
    Continue Shopping
    Log Step    Add ${BIKE_LIGHT} and ${ONESIE} to the cart
    Add To Cart    ${BIKE_LIGHT}    ${ONESIE}
    Log Step    Open the cart
    Open Cart
    Log Step    Start the checkout
    Start Checkout
    Log Step    Enter the customer details and continue
    Enter Customer Details    @{CUSTOMER}
    Log Step    Check that the three products are listed
    Order Products Should Be    ${BACKPACK}    ${BIKE_LIGHT}    ${ONESIE}
    Log Step    Check that the item total is $47.97
    Item Total Should Be    $47.97
    Log Step    Check that the tax is $3.84
    Tax Should Be    $3.84
    Log Step    Check that the total is $51.81
    Total Should Be    $51.81

CHECKOUT-03 Verify Payment And Delivery Details
    Log Step    Start the checkout
    Start Checkout
    Log Step    Enter the customer details and continue
    Enter Customer Details    @{CUSTOMER}
    Log Step    Check the payment card
    Payment Should Be    SauceCard #31337
    Log Step    Check the delivery method
    Delivery Should Be    Free Pony Express Delivery!

CHECKOUT-04 Verify First Name Is Required
    Field Should Be Required    first name    Error: First Name is required    ${EMPTY}    Shopper    560001

CHECKOUT-05 Verify Last Name Is Required
    Field Should Be Required    last name    Error: Last Name is required    Test    ${EMPTY}    560001

CHECKOUT-06 Verify Postal Code Is Required
    Field Should Be Required    postal code    Error: Postal Code is required    Test    Shopper    ${EMPTY}

CHECKOUT-07 Verify Checkout Error Can Be Closed
    Log Step    Start the checkout
    Start Checkout
    Log Step    Continue with an empty form
    Enter Customer Details    ${EMPTY}    ${EMPTY}    ${EMPTY}
    Log Step    Check that an error is shown
    Checkout Error Should Be    Error: First Name is required
    Log Step    Close the error
    Close Checkout Error
    Log Step    Check that the error is gone
    Checkout Error Should Be Gone

CHECKOUT-08 Verify Cancel On Information Page Returns To Cart
    Log Step    Start the checkout
    Start Checkout
    Log Step    Cancel the checkout
    Cancel Checkout
    Log Step    Check that the Your Cart page opens
    Page Title Should Be    Your Cart
    Log Step    Check that ${BACKPACK} is still in the cart
    Cart Products Should Be    ${BACKPACK}

CHECKOUT-09 Verify Cancel On Overview Page Returns To Products
    Log Step    Start the checkout
    Start Checkout
    Log Step    Enter the customer details and continue
    Enter Customer Details    @{CUSTOMER}
    Log Step    Check that the Checkout: Overview page opens
    Page Title Should Be    Checkout: Overview
    Log Step    Cancel the order
    Cancel Checkout
    Log Step    Check that the Products page opens
    Page Title Should Be    Products
    Log Step    Check that the cart icon still shows 1
    Cart Icon Should Show    1

CHECKOUT-10 Verify Cart Is Empty After Order
    Log Step    Start the checkout
    Start Checkout
    Log Step    Enter the customer details and continue
    Enter Customer Details    @{CUSTOMER}
    Log Step    Finish the order
    Finish Order
    Log Step    Click Back Home
    Go Back Home
    Log Step    Check that the Products page opens
    Page Title Should Be    Products
    Log Step    Check that the cart is empty
    Cart Icon Should Be Empty

CHECKOUT-11 Verify Order PDF Can Be Downloaded
    Log Step    Start the checkout
    Start Checkout
    Log Step    Enter the customer details and continue
    Enter Customer Details    @{CUSTOMER}
    Log Step    Finish the order
    Finish Order
    Log Step    Click Generate PDF order
    ${file}=    Download Order PDF
    Log Step    Check the file name
    Should Match Regexp    ${file}    swag-labs-order-.+\\.pdf$
    Log Step    Check that the file is a real PDF
    File Should Be A PDF    ${file}

*** Keywords ***
Open Cart With Backpack
    Open Login Page And Log In
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Open the cart
    Open Cart

Field Should Be Required
    [Arguments]    ${field}    ${message}    @{details}
    Log Step    Start the checkout
    Start Checkout
    Log Step    Leave the ${field} empty and continue
    Enter Customer Details    @{details}
    Log Step    Check the error message: ${message}
    Checkout Error Should Be    ${message}
    Log Step    Check that the information page is still open
    Page Title Should Be    Checkout: Your Information
