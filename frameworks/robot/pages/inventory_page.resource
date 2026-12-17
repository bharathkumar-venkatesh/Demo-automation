*** Settings ***
Resource          ../resources/common.resource

*** Variables ***
${PRODUCT_CARDS}           [data-test="inventory-item"]
${PRODUCT_NAMES}           [data-test="inventory-item-name"]
${PRODUCT_PRICES}          [data-test="inventory-item-price"]
${PRODUCT_DESCRIPTIONS}    [data-test="inventory-item-desc"]
${PRODUCT_IMAGES}          [data-test="inventory-item"] img
${PRODUCT_ADD_BUTTONS}     [data-test="inventory-item"] button[data-test^="add-to-cart"]
${PRODUCT_REMOVE_BUTTONS}  [data-test="inventory-item"] button[data-test^="remove"]
${SORT_MENU}               css:[data-test="product-sort-container"]

*** Keywords ***
Product Card
    [Documentation]    Returns the locator of one product card.
    [Arguments]    ${product}
    RETURN    xpath://*[@data-test="inventory-item"][.//*[@data-test="inventory-item-name"][text()="${product}"]]

Add To Cart
    [Arguments]    @{products}
    FOR    ${product}    IN    @{products}
        ${card}=    Product Card    ${product}
        Click When Ready    ${card}//button[text()="Add to cart"]
    END

Remove From Products Page
    [Arguments]    ${product}
    ${card}=    Product Card    ${product}
    Click When Ready    ${card}//button[text()="Remove"]

Sort Products By
    [Arguments]    ${option}
    Wait Until Element Is Visible    ${SORT_MENU}
    Select From List By Label    ${SORT_MENU}    ${option}

Open Product
    [Arguments]    ${product}
    ${card}=    Product Card    ${product}
    Click When Ready    ${card}//*[@data-test="inventory-item-name"]

Open Product From Image
    [Arguments]    ${product}
    ${card}=    Product Card    ${product}
    Click When Ready    ${card}//img

Get Product Description
    [Arguments]    ${product}
    ${card}=    Product Card    ${product}
    Wait Until Element Is Visible    ${card}
    ${text}=    Get Text    ${card}//*[@data-test="inventory-item-desc"]
    RETURN    ${text}

Product Names Should Be
    [Arguments]    @{names}
    Texts Should Be    ${PRODUCT_NAMES}    @{names}

Product Prices Should Be
    [Arguments]    @{prices}
    Texts Should Be    ${PRODUCT_PRICES}    @{prices}

Product Count Should Be
    [Arguments]    ${number}
    Count Should Be    ${PRODUCT_CARDS}    ${number}

Every Product Should Have A Description
    Count Should Be    ${PRODUCT_DESCRIPTIONS}    6
    ${texts}=    Get Texts    ${PRODUCT_DESCRIPTIONS}
    Should Be True    all($texts)    Check failed: a product has no description

Different Images Should Be
    [Documentation]    Checks how many different pictures the products use.
    [Arguments]    ${number}
    Count Should Be    ${PRODUCT_IMAGES}    6
    ${sources}=    Execute Javascript
    ...    return [...document.querySelectorAll(arguments[0])].map(e => e.getAttribute("src"))
    ...    ARGUMENTS    ${PRODUCT_IMAGES}
    Should Be True    len(set($sources)) == int($number)    Check failed: the products do not have ${number} different images

Add Button Should Be Shown
    [Arguments]    ${product}
    ${card}=    Product Card    ${product}
    Element Should Be Shown    ${card}//button[text()="Add to cart"]

Remove Button Should Be Shown
    [Arguments]    ${product}
    ${card}=    Product Card    ${product}
    Element Should Be Shown    ${card}//button[text()="Remove"]
