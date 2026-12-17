# SauceDemo test cases

63 test cases, each automated in both Playwright and Robot Framework with the same ID and name. The steps of every test are logged when it runs.

**Priority:** High means customers cannot shop if it fails. Medium means a feature is wrong but shopping still works. Low covers links and small details.

## Login and access

Playwright: [login.spec.ts](frameworks/playwright/tests/login.spec.ts). Robot Framework: [login.robot](frameworks/robot/tests/login.robot).

| ID | Test case | Expected result | Priority |
|---|---|---|---|
| LOGIN-01 | Verify Login With Valid Credentials | The Products page opens with six products | High |
| LOGIN-02 | Verify Login Is Refused For Locked Out User | "Sorry, this user has been locked out." | High |
| LOGIN-03 | Verify Login Is Refused With Wrong Password | "Username and password do not match any user in this service" | High |
| LOGIN-04 | Verify Login Is Refused For Unknown User | "Username and password do not match any user in this service" | High |
| LOGIN-05 | Verify Login Is Refused Without Username | "Username is required" | Medium |
| LOGIN-06 | Verify Login Is Refused Without Password | "Password is required" | Medium |
| LOGIN-07 | Verify Login Is Refused With Empty Form | "Username is required" | Medium |
| LOGIN-08 | Verify Login Error Can Be Closed | The error disappears | Low |
| LOGIN-09 | Verify Password Is Masked | The password field hides its text | Medium |
| LOGIN-10 | Verify Logout Returns To Login Page | The login page opens | High |
| LOGIN-11 | Verify Back Button After Logout Does Not Open Products | Access is refused and no products are shown | High |
| LOGIN-12 | Verify Protected Pages Need Login | All six pages refuse access without a login | High |

## Products

Playwright: [products.spec.ts](frameworks/playwright/tests/products.spec.ts). Robot Framework: [products.robot](frameworks/robot/tests/products.robot).

| ID | Test case | Expected result | Priority |
|---|---|---|---|
| PRODUCT-01 | Verify All Products Are Listed With Correct Prices | Six products with the right names and prices | High |
| PRODUCT-02 | Verify Every Product Has Description Image And Add Button | Each product has a description, its own image and a button | Medium |
| PRODUCT-03 | Verify Products Sort By Name A To Z | Names run from A to Z | Medium |
| PRODUCT-04 | Verify Products Sort By Name Z To A | Names run from Z to A | Medium |
| PRODUCT-05 | Verify Products Sort By Price Low To High | Prices go up | Medium |
| PRODUCT-06 | Verify Products Sort By Price High To Low | Prices go down | Medium |
| PRODUCT-07 | Verify Product Can Be Added To Cart | The cart icon shows 1 and the button says Remove | High |
| PRODUCT-08 | Verify All Products Can Be Added To Cart | The cart icon shows 6 | High |
| PRODUCT-09 | Verify Product Can Be Removed On Products Page | The cart count goes down and the Add button returns | Medium |
| PRODUCT-10 | Verify Details Match Products Page | Name, price and description are the same on both pages | Medium |
| PRODUCT-11 | Verify Details Open From Product Image | The right product opens | Low |
| PRODUCT-12 | Verify Product Can Be Added And Removed On Details Page | The cart count goes to 1, then the cart is empty | Medium |
| PRODUCT-13 | Verify Back To Products Button | The Products page opens | Low |

## Cart

Playwright: [cart.spec.ts](frameworks/playwright/tests/cart.spec.ts). Robot Framework: [cart.robot](frameworks/robot/tests/cart.robot).

| ID | Test case | Expected result | Priority |
|---|---|---|---|
| CART-01 | Verify Cart Shows Added Products | Names, prices and quantities are right | High |
| CART-02 | Verify Product Can Be Removed From Cart | Only the other product is left | High |
| CART-03 | Verify Continue Shopping Keeps Cart | The Products page opens and the cart is unchanged | Medium |
| CART-04 | Verify Cart Is Kept After Page Reload | The product is still in the cart | Medium |
| CART-05 | Verify Cart Is Kept After Logout And Login | The product is still in the cart | Medium |
| CART-06 | Verify New Cart Is Empty | No products and no number on the cart icon | Low |

## Checkout

Playwright: [checkout.spec.ts](frameworks/playwright/tests/checkout.spec.ts). Robot Framework: [checkout.robot](frameworks/robot/tests/checkout.robot).

| ID | Test case | Expected result | Priority |
|---|---|---|---|
| CHECKOUT-01 | Verify Order Can Be Completed | Total is $32.39 and the thank you message is shown | High |
| CHECKOUT-02 | Verify Totals For Several Products | Items $47.97, tax $3.84, total $51.81 | High |
| CHECKOUT-03 | Verify Payment And Delivery Details | The payment card and delivery method are shown | Medium |
| CHECKOUT-04 | Verify First Name Is Required | "First Name is required" | Medium |
| CHECKOUT-05 | Verify Last Name Is Required | "Last Name is required" | Medium |
| CHECKOUT-06 | Verify Postal Code Is Required | "Postal Code is required" | Medium |
| CHECKOUT-07 | Verify Checkout Error Can Be Closed | The error disappears | Low |
| CHECKOUT-08 | Verify Cancel On Information Page Returns To Cart | The cart opens with the product still in it | Medium |
| CHECKOUT-09 | Verify Cancel On Overview Page Returns To Products | The Products page opens and the cart is unchanged | Medium |
| CHECKOUT-10 | Verify Cart Is Empty After Order | The cart icon shows no number | High |
| CHECKOUT-11 | Verify Order PDF Can Be Downloaded | A real PDF file is downloaded | Medium |

## Menu, footer and Dynamic Catalog

Playwright: [navigation.spec.ts](frameworks/playwright/tests/navigation.spec.ts). Robot Framework: [navigation.robot](frameworks/robot/tests/navigation.robot).

| ID | Test case | Expected result | Priority |
|---|---|---|---|
| MENU-01 | Verify Menu Opens And Closes | The menu opens, then closes | Medium |
| MENU-02 | Verify All Items Link Opens Products | The Products page opens | Medium |
| MENU-03 | Verify About Link Address | The link points to saucelabs.com | Low |
| MENU-04 | Verify Reset App State Empties Cart | The cart is empty | Medium |
| FOOTER-01 | Verify Social Links And Copyright | Three links have the right address and the copyright is shown | Low |
| CATALOG-01 | Verify Lazy Load Shows More Products On Scroll | More products load after scrolling | Medium |
| CATALOG-02 | Verify Spinner Is Replaced By Products | The spinner goes away and six products are shown | Medium |
| CATALOG-03 | Verify Slider Dot Opens Its Slide | The fifth dot shows the fifth product | Low |
| CATALOG-04 | Verify Slider Moves By Itself | The slide changes without a click | Low |

## Known defects

Playwright: [known-defects.spec.ts](frameworks/playwright/tests/known-defects.spec.ts). Robot Framework: [known_defects.robot](frameworks/robot/tests/known_defects.robot).

These tests describe the correct behaviour, which the shop does not have today. **A pass here means the defect is still present.** If the shop fixes a defect, its test fails and tells you to turn it into a normal test.

DEFECT-01 and DEFECT-02 affect every user. SauceDemo breaks the other users on purpose, for practice. The three second limit in DEFECT-08 is our own choice.

| ID | Test case | What happens today | Priority |
|---|---|---|---|
| DEFECT-01 | Verify Empty Cart Cannot Be Checked Out | An empty cart can be checked out | High |
| DEFECT-02 | Verify Reset App State Restores Add Buttons | The button still says Remove until the page is reloaded | Low |
| DEFECT-03 | Verify Problem User Sees Correct Images | Every product shows the same image | Medium |
| DEFECT-04 | Verify Problem User Can Sort Products | Sorting does not change the order | Medium |
| DEFECT-05 | Verify Problem User Opens Correct Product | A different product opens | High |
| DEFECT-06 | Verify Problem User Can Add Every Product | Some products are not added to the cart | High |
| DEFECT-07 | Verify Problem User Can Enter Checkout Details | The last name cannot be entered | High |
| DEFECT-08 | Verify Slow User Logs In Within Three Seconds | Login takes about five seconds | Medium |
| DEFECT-09 | Verify Error User Can Sort Products | An alert is shown and the order does not change | Medium |
| DEFECT-10 | Verify Error User Can Remove Product | The product stays in the cart | High |
| DEFECT-11 | Verify Error User Can Finish Order | The order is never completed | High |
| DEFECT-12 | Verify Visual User Sees Correct Prices | The prices are wrong | High |
