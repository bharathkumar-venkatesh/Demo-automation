*** Variables ***
${URL}                 https://www.saucedemo.com
${PASSWORD}            secret_sauce

${STANDARD_USER}       standard_user
${LOCKED_OUT_USER}     locked_out_user
${PROBLEM_USER}        problem_user
${SLOW_USER}           performance_glitch_user
${ERROR_USER}          error_user
${VISUAL_USER}         visual_user

${BACKPACK}            Sauce Labs Backpack
${BIKE_LIGHT}          Sauce Labs Bike Light
${BOLT_SHIRT}          Sauce Labs Bolt T-Shirt
${FLEECE_JACKET}       Sauce Labs Fleece Jacket
${ONESIE}              Sauce Labs Onesie
${RED_SHIRT}           Test.allTheThings() T-Shirt (Red)

# In the order the shop lists them by default: name, A to Z.
@{NAMES_A_TO_Z}        ${BACKPACK}    ${BIKE_LIGHT}    ${BOLT_SHIRT}    ${FLEECE_JACKET}    ${ONESIE}    ${RED_SHIRT}
@{NAMES_Z_TO_A}        ${RED_SHIRT}    ${ONESIE}    ${FLEECE_JACKET}    ${BOLT_SHIRT}    ${BIKE_LIGHT}    ${BACKPACK}
@{PRICES_A_TO_Z}       $29.99    $9.99    $15.99    $49.99    $7.99    $15.99
@{PRICES_LOW_TO_HIGH}  $7.99    $9.99    $15.99    $15.99    $29.99    $49.99
@{PRICES_HIGH_TO_LOW}  $49.99    $29.99    $15.99    $15.99    $9.99    $7.99

@{CUSTOMER}            Test    Shopper    560001

@{PROTECTED_PAGES}     /inventory.html    /inventory-item.html    /cart.html
...                    /checkout-step-one.html    /checkout-step-two.html    /checkout-complete.html
