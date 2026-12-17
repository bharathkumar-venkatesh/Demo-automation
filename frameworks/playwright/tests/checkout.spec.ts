import { readFile } from 'node:fs/promises';
import { test, expect } from '../fixtures/test';
import { BACKPACK, BIKE_LIGHT, ONESIE, customer, users } from '../data/shop';

test.describe('Checkout', () => {
  test.beforeEach(async ({ step, loginPage, inventoryPage, header }) => {
    await step('Open the shop login page', () => loginPage.open());
    await step('Log in as standard_user', () => loginPage.login(users.standard));
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Open the cart', () => header.openCart());
  });

  test('CHECKOUT-01 Verify Order Can Be Completed', async ({ step, header, cartPage, checkoutPage }) => {
    await step('Start the checkout', () => cartPage.checkout());
    await step('Enter the customer details and continue', () => checkoutPage.enterDetails(customer));
    await step('Check that the total with tax is $32.39', () => expect(checkoutPage.total).toHaveText('Total: $32.39'));
    await step('Finish the order', () => checkoutPage.finish());
    await step('Check that the Checkout: Complete! page opens', () => expect(header.title).toHaveText('Checkout: Complete!'));
    await step('Check the thank you message', () => expect(checkoutPage.thankYou).toHaveText('Thank you for your order!'));
  });

  test('CHECKOUT-02 Verify Totals For Several Products', async ({ step, cartPage, inventoryPage, header, checkoutPage }) => {
    await step('Go back to the Products page', () => cartPage.continueShopping());
    await step(`Add ${BIKE_LIGHT} and ${ONESIE} to the cart`, () => inventoryPage.addToCart(BIKE_LIGHT, ONESIE));
    await step('Open the cart', () => header.openCart());
    await step('Start the checkout', () => cartPage.checkout());
    await step('Enter the customer details and continue', () => checkoutPage.enterDetails(customer));
    await step('Check that the three products are listed', () => expect(checkoutPage.itemNames).toHaveText([BACKPACK, BIKE_LIGHT, ONESIE]));
    await step('Check that the item total is $47.97', () => expect(checkoutPage.itemTotal).toHaveText('Item total: $47.97'));
    await step('Check that the tax is $3.84', () => expect(checkoutPage.tax).toHaveText('Tax: $3.84'));
    await step('Check that the total is $51.81', () => expect(checkoutPage.total).toHaveText('Total: $51.81'));
  });

  test('CHECKOUT-03 Verify Payment And Delivery Details', async ({ step, cartPage, checkoutPage }) => {
    await step('Start the checkout', () => cartPage.checkout());
    await step('Enter the customer details and continue', () => checkoutPage.enterDetails(customer));
    await step('Check the payment card', () => expect(checkoutPage.payment).toHaveText('SauceCard #31337'));
    await step('Check the delivery method', () => expect(checkoutPage.delivery).toHaveText('Free Pony Express Delivery!'));
  });

  const required = [
    { name: 'CHECKOUT-04 Verify First Name Is Required', field: 'first name', details: { ...customer, firstName: '' }, message: 'Error: First Name is required' },
    { name: 'CHECKOUT-05 Verify Last Name Is Required', field: 'last name', details: { ...customer, lastName: '' }, message: 'Error: Last Name is required' },
    { name: 'CHECKOUT-06 Verify Postal Code Is Required', field: 'postal code', details: { ...customer, postalCode: '' }, message: 'Error: Postal Code is required' },
  ];
  for (const { name, field, details, message } of required) {
    test(name, async ({ step, header, cartPage, checkoutPage }) => {
      await step('Start the checkout', () => cartPage.checkout());
      await step(`Leave the ${field} empty and continue`, () => checkoutPage.enterDetails(details));
      await step(`Check the error message: ${message}`, () => expect(checkoutPage.error).toHaveText(message));
      await step('Check that the information page is still open', () => expect(header.title).toHaveText('Checkout: Your Information'));
    });
  }

  test('CHECKOUT-07 Verify Checkout Error Can Be Closed', async ({ step, cartPage, checkoutPage }) => {
    await step('Start the checkout', () => cartPage.checkout());
    await step('Continue with an empty form', () => checkoutPage.enterDetails({ firstName: '', lastName: '', postalCode: '' }));
    await step('Check that an error is shown', () => expect(checkoutPage.error).toBeVisible());
    await step('Close the error', () => checkoutPage.closeErrorButton.click());
    await step('Check that the error is gone', () => expect(checkoutPage.error).toBeHidden());
  });

  test('CHECKOUT-08 Verify Cancel On Information Page Returns To Cart', async ({ step, header, cartPage, checkoutPage }) => {
    await step('Start the checkout', () => cartPage.checkout());
    await step('Cancel the checkout', () => checkoutPage.cancel());
    await step('Check that the Your Cart page opens', () => expect(header.title).toHaveText('Your Cart'));
    await step(`Check that ${BACKPACK} is still in the cart`, () => expect(cartPage.names).toHaveText([BACKPACK]));
  });

  test('CHECKOUT-09 Verify Cancel On Overview Page Returns To Products', async ({ step, header, cartPage, checkoutPage }) => {
    await step('Start the checkout', () => cartPage.checkout());
    await step('Enter the customer details and continue', () => checkoutPage.enterDetails(customer));
    await step('Check that the Checkout: Overview page opens', () => expect(header.title).toHaveText('Checkout: Overview'));
    await step('Cancel the order', () => checkoutPage.cancel());
    await step('Check that the Products page opens', () => expect(header.title).toHaveText('Products'));
    await step('Check that the cart icon still shows 1', () => expect(header.cartBadge).toHaveText('1'));
  });

  test('CHECKOUT-10 Verify Cart Is Empty After Order', async ({ step, header, cartPage, checkoutPage }) => {
    await step('Start the checkout', () => cartPage.checkout());
    await step('Enter the customer details and continue', () => checkoutPage.enterDetails(customer));
    await step('Finish the order', () => checkoutPage.finish());
    await step('Click Back Home', () => checkoutPage.backHomeButton.click());
    await step('Check that the Products page opens', () => expect(header.title).toHaveText('Products'));
    await step('Check that the cart is empty', () => expect(header.cartBadge).toBeHidden());
  });

  test('CHECKOUT-11 Verify Order PDF Can Be Downloaded', async ({ step, cartPage, checkoutPage }) => {
    await step('Start the checkout', () => cartPage.checkout());
    await step('Enter the customer details and continue', () => checkoutPage.enterDetails(customer));
    await step('Finish the order', () => checkoutPage.finish());
    const download = await step('Click Generate PDF order', () => checkoutPage.downloadPdf());
    await step('Check the file name', () => expect(download.suggestedFilename()).toMatch(/^swag-labs-order-.+\.pdf$/));
    await step('Check that the file is a real PDF', async () => {
      const file = await readFile(await download.path());
      expect(file.subarray(0, 5).toString()).toBe('%PDF-');
    });
  });
});
