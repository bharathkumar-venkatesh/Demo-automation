*** Settings ***
Resource          ../resources/common.resource

*** Variables ***
${CART_NAMES}         .cart_item [data-test="inventory-item-name"]
${CART_PRICES}        .cart_item [data-test="inventory-item-price"]
${CART_QUANTITIES}    .cart_item [data-test="item-quantity"]
${CART_CONTINUE}      css:[data-test="continue-shopping"]
${CART_CHECKOUT}      css:[data-test="checkout"]

*** Keywords ***
Cart Products Should Be
    [Documentation]    Call without products to check that the cart page is empty.
    [Arguments]    @{names}
    Texts Should Be    ${CART_NAMES}    @{names}

Cart Prices Should Be
    [Arguments]    @{prices}
    Texts Should Be    ${CART_PRICES}    @{prices}

Cart Quantities Should Be
    [Arguments]    @{quantities}
    Texts Should Be    ${CART_QUANTITIES}    @{quantities}

Remove From Cart Page
    [Arguments]    ${product}
    Click When Ready    xpath://*[@data-test="inventory-item"][.//*[text()="${product}"]]//button[text()="Remove"]

Continue Shopping
    Click When Ready    ${CART_CONTINUE}

Start Checkout
    Click When Ready    ${CART_CHECKOUT}
