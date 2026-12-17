*** Settings ***
Documentation     The three checkout screens: your information, overview and complete.
Resource          ../resources/common.resource

*** Variables ***
${CHECKOUT_FIRST_NAME}     css:[data-test="firstName"]
${CHECKOUT_LAST_NAME}      css:[data-test="lastName"]
${CHECKOUT_POSTAL_CODE}    css:[data-test="postalCode"]
${CHECKOUT_ERROR}          [data-test="error"]
${CHECKOUT_CLOSE_ERROR}    css:[data-test="error-button"]
${CHECKOUT_CONTINUE}       css:[data-test="continue"]
${CHECKOUT_CANCEL}         css:[data-test="cancel"]
${CHECKOUT_NAMES}          .cart_item [data-test="inventory-item-name"]
${CHECKOUT_PAYMENT}        [data-test="payment-info-value"]
${CHECKOUT_DELIVERY}       [data-test="shipping-info-value"]
${CHECKOUT_ITEM_TOTAL}     [data-test="subtotal-label"]
${CHECKOUT_TAX}            [data-test="tax-label"]
${CHECKOUT_TOTAL}          [data-test="total-label"]
${CHECKOUT_FINISH}         css:[data-test="finish"]
${CHECKOUT_THANK_YOU}      [data-test="complete-header"]
${CHECKOUT_BACK_HOME}      css:[data-test="back-to-products"]
${CHECKOUT_PDF}            css:[data-test="generate-pdf-order"]

*** Keywords ***
Enter Customer Details
    [Documentation]    Fills in the form and clicks Continue.
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Wait Until Element Is Visible    ${CHECKOUT_FIRST_NAME}
    Input Text    ${CHECKOUT_FIRST_NAME}    ${first_name}
    Input Text    ${CHECKOUT_LAST_NAME}    ${last_name}
    Input Text    ${CHECKOUT_POSTAL_CODE}    ${postal_code}
    Click When Ready    ${CHECKOUT_CONTINUE}

Checkout Error Should Be
    [Arguments]    ${message}
    Texts Should Be    ${CHECKOUT_ERROR}    ${message}

Close Checkout Error
    Click When Ready    ${CHECKOUT_CLOSE_ERROR}

Checkout Error Should Be Gone
    Element Should Be Gone    css:${CHECKOUT_ERROR}

Cancel Checkout
    Click When Ready    ${CHECKOUT_CANCEL}

Order Products Should Be
    [Arguments]    @{names}
    Texts Should Be    ${CHECKOUT_NAMES}    @{names}

Payment Should Be
    [Arguments]    ${text}
    Texts Should Be    ${CHECKOUT_PAYMENT}    ${text}

Delivery Should Be
    [Arguments]    ${text}
    Texts Should Be    ${CHECKOUT_DELIVERY}    ${text}

Item Total Should Be
    [Arguments]    ${amount}
    Texts Should Be    ${CHECKOUT_ITEM_TOTAL}    Item total: ${amount}

Tax Should Be
    [Arguments]    ${amount}
    Texts Should Be    ${CHECKOUT_TAX}    Tax: ${amount}

Total Should Be
    [Arguments]    ${amount}
    Texts Should Be    ${CHECKOUT_TOTAL}    Total: ${amount}

Finish Order
    Click When Ready    ${CHECKOUT_FINISH}

Thank You Message Should Be Shown
    Texts Should Be    ${CHECKOUT_THANK_YOU}    Thank you for your order!

Go Back Home
    Click When Ready    ${CHECKOUT_BACK_HOME}

Download Order PDF
    [Documentation]    Returns the path of the downloaded file.
    Click When Ready    ${CHECKOUT_PDF}
    Wait Until Created    ${DOWNLOADS}${/}*.pdf    10s
    @{files}=    List Files In Directory    ${DOWNLOADS}    *.pdf    absolute=True
    RETURN    ${files}[0]

File Should Be A PDF
    [Arguments]    ${path}
    ${content}=    Get Binary File    ${path}
    Should Be True    $content.startswith(b'%PDF-')    The file is not a PDF: ${path}
