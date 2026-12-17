import { test, expect } from '../fixtures/test';
import { BACKPACK, BIKE_LIGHT, users } from '../data/shop';

test.describe('Cart', () => {
  test.beforeEach(async ({ step, loginPage }) => {
    await step('Open the shop login page', () => loginPage.open());
    await step('Log in as standard_user', () => loginPage.login(users.standard));
  });

  test('CART-01 Verify Cart Shows Added Products', async ({ step, inventoryPage, header, cartPage }) => {
    await step(`Add ${BACKPACK} and ${BIKE_LIGHT} to the cart`, () => inventoryPage.addToCart(BACKPACK, BIKE_LIGHT));
    await step('Open the cart', () => header.openCart());
    await step('Check that each quantity is 1', () => expect(cartPage.quantities).toHaveText(['1', '1']));
    await step('Check the product names', () => expect(cartPage.names).toHaveText([BACKPACK, BIKE_LIGHT]));
    await step('Check the product prices', () => expect(cartPage.prices).toHaveText(['$29.99', '$9.99']));
  });

  test('CART-02 Verify Product Can Be Removed From Cart', async ({ step, inventoryPage, header, cartPage }) => {
    await step(`Add ${BACKPACK} and ${BIKE_LIGHT} to the cart`, () => inventoryPage.addToCart(BACKPACK, BIKE_LIGHT));
    await step('Open the cart', () => header.openCart());
    await step(`Remove ${BACKPACK}`, () => cartPage.remove(BACKPACK));
    await step(`Check that only ${BIKE_LIGHT} is left`, () => expect(cartPage.names).toHaveText([BIKE_LIGHT]));
    await step('Check that the cart icon shows 1', () => expect(header.cartBadge).toHaveText('1'));
  });

  test('CART-03 Verify Continue Shopping Keeps Cart', async ({ step, inventoryPage, header, cartPage }) => {
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Open the cart', () => header.openCart());
    await step('Click Continue Shopping', () => cartPage.continueShopping());
    await step('Check that the Products page opens', () => expect(header.title).toHaveText('Products'));
    await step('Check that the cart icon still shows 1', () => expect(header.cartBadge).toHaveText('1'));
  });

  test('CART-04 Verify Cart Is Kept After Page Reload', async ({ page, step, inventoryPage, header, cartPage }) => {
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Reload the page', () => page.reload());
    await step('Open the cart', () => header.openCart());
    await step(`Check that ${BACKPACK} is still in the cart`, () => expect(cartPage.names).toHaveText([BACKPACK]));
  });

  test('CART-05 Verify Cart Is Kept After Logout And Login', async ({ step, loginPage, inventoryPage, header, cartPage }) => {
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Log out from the menu', () => header.logout());
    await step('Log in again as standard_user', () => loginPage.login(users.standard));
    await step('Open the cart', () => header.openCart());
    await step(`Check that ${BACKPACK} is still in the cart`, () => expect(cartPage.names).toHaveText([BACKPACK]));
  });

  test('CART-06 Verify New Cart Is Empty', async ({ step, header, cartPage }) => {
    await step('Open the cart', () => header.openCart());
    await step('Check that the Your Cart page opens', () => expect(header.title).toHaveText('Your Cart'));
    await step('Check that the cart has no products', () => expect(cartPage.items).toHaveCount(0));
    await step('Check that the cart icon shows no number', () => expect(header.cartBadge).toBeHidden());
  });
});
