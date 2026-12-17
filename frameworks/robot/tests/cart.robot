*** Settings ***
Documentation     Cart
Resource          ../pages/login_page.resource
Resource          ../pages/header_footer.resource
Resource          ../pages/inventory_page.resource
Resource          ../pages/cart_page.resource
Test Setup        Open Login Page And Log In
Test Teardown     Close Browser After Test

*** Test Cases ***
CART-01 Verify Cart Shows Added Products
    Log Step    Add ${BACKPACK} and ${BIKE_LIGHT} to the cart
    Add To Cart    ${BACKPACK}    ${BIKE_LIGHT}
    Log Step    Open the cart
    Open Cart
    Log Step    Check that each quantity is 1
    Cart Quantities Should Be    1    1
    Log Step    Check the product names
    Cart Products Should Be    ${BACKPACK}    ${BIKE_LIGHT}
    Log Step    Check the product prices
    Cart Prices Should Be    $29.99    $9.99

CART-02 Verify Product Can Be Removed From Cart
    Log Step    Add ${BACKPACK} and ${BIKE_LIGHT} to the cart
    Add To Cart    ${BACKPACK}    ${BIKE_LIGHT}
    Log Step    Open the cart
    Open Cart
    Log Step    Remove ${BACKPACK}
    Remove From Cart Page    ${BACKPACK}
    Log Step    Check that only ${BIKE_LIGHT} is left
    Cart Products Should Be    ${BIKE_LIGHT}
    Log Step    Check that the cart icon shows 1
    Cart Icon Should Show    1

CART-03 Verify Continue Shopping Keeps Cart
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Open the cart
    Open Cart
    Log Step    Click Continue Shopping
    Continue Shopping
    Log Step    Check that the Products page opens
    Page Title Should Be    Products
    Log Step    Check that the cart icon still shows 1
    Cart Icon Should Show    1

CART-04 Verify Cart Is Kept After Page Reload
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Reload the page
    Reload Page
    Log Step    Open the cart
    Open Cart
    Log Step    Check that ${BACKPACK} is still in the cart
    Cart Products Should Be    ${BACKPACK}

CART-05 Verify Cart Is Kept After Logout And Login
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Log out from the menu
    Log Out
    Log Step    Log in again as ${STANDARD_USER}
    Log In And Wait For Products    ${STANDARD_USER}
    Log Step    Open the cart
    Open Cart
    Log Step    Check that ${BACKPACK} is still in the cart
    Cart Products Should Be    ${BACKPACK}

CART-06 Verify New Cart Is Empty
    Log Step    Open the cart
    Open Cart
    Log Step    Check that the Your Cart page opens
    Page Title Should Be    Your Cart
    Log Step    Check that the cart has no products
    Cart Products Should Be
    Log Step    Check that the cart icon shows no number
    Cart Icon Should Be Empty
