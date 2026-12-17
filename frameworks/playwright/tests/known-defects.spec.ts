import { test, expect } from '../fixtures/test';
import { BACKPACK, BOLT_SHIRT, customer, products, users } from '../data/shop';

// Each test describes the correct behaviour. It passes while the defect is present
// and fails when the shop fixes it. SauceDemo breaks some users on purpose.
const quick = { timeout: 2000 };
const reversedNames = products.map(p => p.name).reverse();

test.describe('Known Defects', { tag: '@known-defect' }, () => {
  test.beforeEach(async ({ step, loginPage }) => {
    await step('Open the shop login page', () => loginPage.open());
  });

  test('DEFECT-01 Verify Empty Cart Cannot Be Checked Out', async ({ step, knownDefect, loginPage, header, cartPage, checkoutPage }) => {
    await step('Log in as standard_user', () => loginPage.login(users.standard));
    await step('Open the empty cart', () => header.openCart());
    await step('Start the checkout', () => cartPage.checkout());
    await knownDefect('an empty cart can be checked out', async () => {
      const opened = await checkoutPage.firstName.waitFor(quick).then(() => true, () => false);
      expect(opened, 'the checkout form should stay closed').toBe(false);
    });
  });

  test('DEFECT-02 Verify Reset App State Restores Add Buttons', async ({ step, knownDefect, loginPage, inventoryPage, header }) => {
    await step('Log in as standard_user', () => loginPage.login(users.standard));
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Click Reset App State in the menu', () => header.resetAppState());
    await step('Check that the cart is empty', () => expect(header.cartBadge).toBeHidden());
    await knownDefect('the button still says Remove after a reset', () => expect(inventoryPage.addButton(BACKPACK)).toBeVisible(quick));
  });

  test('DEFECT-03 Verify Problem User Sees Correct Images', async ({ step, knownDefect, loginPage, inventoryPage }) => {
    await step('Log in as problem_user', () => loginPage.login(users.problem));
    await step('Check that six images are shown', () => expect(inventoryPage.images).toHaveCount(6));
    await knownDefect('every product shows the same image', async () => expect(await inventoryPage.differentImages()).toBe(6));
  });

  test('DEFECT-04 Verify Problem User Can Sort Products', async ({ step, knownDefect, loginPage, inventoryPage }) => {
    await step('Log in as problem_user', () => loginPage.login(users.problem));
    await step('Sort by name, Z to A', () => inventoryPage.sortBy('Name (Z to A)'));
    await knownDefect('sorting does not change the order', () => expect(inventoryPage.names).toHaveText(reversedNames, quick));
  });

  test('DEFECT-05 Verify Problem User Opens Correct Product', async ({ step, knownDefect, loginPage, inventoryPage, productPage }) => {
    await step('Log in as problem_user', () => loginPage.login(users.problem));
    await step(`Open ${BACKPACK} from its name`, () => inventoryPage.openProduct(BACKPACK));
    await step('Check that the details page opens', () => expect(productPage.backButton).toBeVisible());
    await knownDefect('a different product opens', () => expect(productPage.name).toHaveText(BACKPACK, quick));
  });

  test('DEFECT-06 Verify Problem User Can Add Every Product', async ({ step, knownDefect, loginPage, inventoryPage, header }) => {
    await step('Log in as problem_user', () => loginPage.login(users.problem));
    await step(`Add ${BOLT_SHIRT} to the cart`, () => inventoryPage.addToCart(BOLT_SHIRT));
    await knownDefect(`${BOLT_SHIRT} is not added to the cart`, () => expect(header.cartBadge).toHaveText('1', quick));
  });

  test('DEFECT-07 Verify Problem User Can Enter Checkout Details', async ({ step, knownDefect, loginPage, inventoryPage, header, cartPage, checkoutPage }) => {
    await step('Log in as problem_user', () => loginPage.login(users.problem));
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Open the cart', () => header.openCart());
    await step('Start the checkout', () => cartPage.checkout());
    await step('Enter the customer details and continue', () => checkoutPage.enterDetails(customer));
    await knownDefect('the last name cannot be entered', () => expect(header.title).toHaveText('Checkout: Overview', quick));
  });

  test('DEFECT-08 Verify Slow User Logs In Within Three Seconds', async ({ step, knownDefect, loginPage, header }) => {
    const start = Date.now();
    await step('Log in as performance_glitch_user', () => loginPage.login(users.slow));
    await step('Wait for the Products page to open', () => expect(header.title).toHaveText('Products', { timeout: 20_000 }));
    const seconds = (Date.now() - start) / 1000;
    await knownDefect(`login took ${seconds.toFixed(1)} seconds`, () => expect(seconds).toBeLessThan(3));
  });

  test('DEFECT-09 Verify Error User Can Sort Products', async ({ step, knownDefect, loginPage, inventoryPage }) => {
    await step('Log in as error_user', () => loginPage.login(users.error));
    await step('Sort by name, Z to A', () => inventoryPage.sortBy('Name (Z to A)'));
    await knownDefect('sorting shows an alert and does not change the order', () => expect(inventoryPage.names).toHaveText(reversedNames, quick));
  });

  test('DEFECT-10 Verify Error User Can Remove Product', async ({ step, knownDefect, loginPage, inventoryPage, header }) => {
    await step('Log in as error_user', () => loginPage.login(users.error));
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Check that the cart icon shows 1', () => expect(header.cartBadge).toHaveText('1'));
    await step(`Remove ${BACKPACK}`, () => inventoryPage.removeFromCart(BACKPACK));
    await knownDefect('the product stays in the cart', () => expect(header.cartBadge).toBeHidden(quick));
  });

  test('DEFECT-11 Verify Error User Can Finish Order', async ({ step, knownDefect, loginPage, inventoryPage, header, cartPage, checkoutPage }) => {
    await step('Log in as error_user', () => loginPage.login(users.error));
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Open the cart', () => header.openCart());
    await step('Start the checkout', () => cartPage.checkout());
    await step('Enter the customer details and continue', () => checkoutPage.enterDetails(customer));
    await step('Finish the order', () => checkoutPage.finish());
    await knownDefect('the order is never completed', () => expect(checkoutPage.thankYou).toBeVisible(quick));
  });

  test('DEFECT-12 Verify Visual User Sees Correct Prices', async ({ step, knownDefect, loginPage, inventoryPage }) => {
    await step('Log in as visual_user', () => loginPage.login(users.visual));
    await step('Check that six products are shown', () => expect(inventoryPage.cards).toHaveCount(6));
    await knownDefect('the prices are wrong', () => expect(inventoryPage.prices).toHaveText(products.map(p => p.price), quick));
  });
});
