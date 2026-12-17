*** Settings ***
Documentation     Products
Resource          ../pages/login_page.resource
Resource          ../pages/header_footer.resource
Resource          ../pages/inventory_page.resource
Resource          ../pages/product_page.resource
Test Setup        Open Login Page And Log In
Test Teardown     Close Browser After Test

*** Test Cases ***
PRODUCT-01 Verify All Products Are Listed With Correct Prices
    Log Step    Check the six product names
    Product Names Should Be    @{NAMES_A_TO_Z}
    Log Step    Check the six product prices
    Product Prices Should Be    @{PRICES_A_TO_Z}

PRODUCT-02 Verify Every Product Has Description Image And Add Button
    Log Step    Check that every product has a description
    Every Product Should Have A Description
    Log Step    Check that every product has its own image
    Different Images Should Be    6
    Log Step    Check that every product has an Add to cart button
    Count Should Be    ${PRODUCT_ADD_BUTTONS}    6

PRODUCT-03 Verify Products Sort By Name A To Z
    Log Step    Sort by name, Z to A, to change the default order
    Sort Products By    Name (Z to A)
    Log Step    Sort by name, A to Z
    Sort Products By    Name (A to Z)
    Log Step    Check that the names run from A to Z
    Product Names Should Be    @{NAMES_A_TO_Z}

PRODUCT-04 Verify Products Sort By Name Z To A
    Log Step    Sort by name, Z to A
    Sort Products By    Name (Z to A)
    Log Step    Check that the names run from Z to A
    Product Names Should Be    @{NAMES_Z_TO_A}

PRODUCT-05 Verify Products Sort By Price Low To High
    Log Step    Sort by price, low to high
    Sort Products By    Price (low to high)
    Log Step    Check that the prices go up
    Product Prices Should Be    @{PRICES_LOW_TO_HIGH}

PRODUCT-06 Verify Products Sort By Price High To Low
    Log Step    Sort by price, high to low
    Sort Products By    Price (high to low)
    Log Step    Check that the prices go down
    Product Prices Should Be    @{PRICES_HIGH_TO_LOW}

PRODUCT-07 Verify Product Can Be Added To Cart
    Log Step    Check that the cart starts empty
    Page Title Should Be    Products
    Cart Icon Should Be Empty
    Log Step    Add ${BACKPACK} to the cart
    Add To Cart    ${BACKPACK}
    Log Step    Check that the cart icon shows 1
    Cart Icon Should Show    1
    Log Step    Check that the button now says Remove
    Remove Button Should Be Shown    ${BACKPACK}

PRODUCT-08 Verify All Products Can Be Added To Cart
    Log Step    Add all six products to the cart
    Add To Cart    @{NAMES_A_TO_Z}
    Log Step    Check that the cart icon shows 6
    Cart Icon Should Show    6
    Log Step    Check that all six buttons say Remove
    Count Should Be    ${PRODUCT_REMOVE_BUTTONS}    6

PRODUCT-09 Verify Product Can Be Removed On Products Page
    Log Step    Add ${BACKPACK} and ${BIKE_LIGHT} to the cart
    Add To Cart    ${BACKPACK}    ${BIKE_LIGHT}
    Log Step    Remove ${BACKPACK}
    Remove From Products Page    ${BACKPACK}
    Log Step    Check that the cart icon shows 1
    Cart Icon Should Show    1
    Log Step    Check that the Add to cart button is back
    Add Button Should Be Shown    ${BACKPACK}

PRODUCT-10 Verify Details Match Products Page
    Log Step    Read the description of ${BACKPACK}
    ${description}=    Get Product Description    ${BACKPACK}
    Log Step    Open ${BACKPACK} from its name
    Open Product    ${BACKPACK}
    Log Step    Check that the details page opens
    Details Page Should Be Open
    Log Step    Check the name on the details page
    Details Name Should Be    ${BACKPACK}
    Log Step    Check the price on the details page
    Details Price Should Be    $29.99
    Log Step    Check the description on the details page
    Details Description Should Be    ${description}

PRODUCT-11 Verify Details Open From Product Image
    Log Step    Click the image of ${BIKE_LIGHT}
    Open Product From Image    ${BIKE_LIGHT}
    Log Step    Check that the details page opens
    Details Page Should Be Open
    Log Step    Check that it is the right product
    Details Name Should Be    ${BIKE_LIGHT}

PRODUCT-12 Verify Product Can Be Added And Removed On Details Page
    Log Step    Open ${BACKPACK} from its name
    Open Product    ${BACKPACK}
    Log Step    Add the product to the cart
    Add To Cart From Details
    Log Step    Check that the cart icon shows 1
    Cart Icon Should Show    1
    Log Step    Remove the product from the cart
    Remove From Cart On Details
    Log Step    Check that the cart is empty
    Cart Icon Should Be Empty

PRODUCT-13 Verify Back To Products Button
    Log Step    Open ${BACKPACK} from its name
    Open Product    ${BACKPACK}
    Log Step    Click Back to products
    Go Back To Products
    Log Step    Check that the Products page opens
    Page Title Should Be    Products
