*** Settings ***
Resource          ../resources/common.resource

*** Variables ***
${DETAILS_NAME}           [data-test="inventory-item-name"]
${DETAILS_PRICE}          [data-test="inventory-item-price"]
${DETAILS_DESCRIPTION}    [data-test="inventory-item-desc"]
${DETAILS_ADD}            css:[data-test="add-to-cart"]
${DETAILS_REMOVE}         css:[data-test="remove"]
${DETAILS_BACK}           css:[data-test="back-to-products"]

*** Keywords ***
Details Page Should Be Open
    Element Should Be Shown    ${DETAILS_BACK}

Details Name Should Be
    [Arguments]    ${name}
    Texts Should Be    ${DETAILS_NAME}    ${name}

Details Price Should Be
    [Arguments]    ${price}
    Texts Should Be    ${DETAILS_PRICE}    ${price}

Details Description Should Be
    [Arguments]    ${description}
    Texts Should Be    ${DETAILS_DESCRIPTION}    ${description}

Add To Cart From Details
    Click When Ready    ${DETAILS_ADD}

Remove From Cart On Details
    Click When Ready    ${DETAILS_REMOVE}

Go Back To Products
    Click When Ready    ${DETAILS_BACK}
