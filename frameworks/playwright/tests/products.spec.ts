import { test, expect } from '../fixtures/test';
import { BACKPACK, BIKE_LIGHT, products, users } from '../data/shop';

const names = products.map(p => p.name);
const lowToHigh = ['$7.99', '$9.99', '$15.99', '$15.99', '$29.99', '$49.99'];

test.describe('Products', () => {
  test.beforeEach(async ({ step, loginPage }) => {
    await step('Open the shop login page', () => loginPage.open());
    await step('Log in as standard_user', () => loginPage.login(users.standard));
  });

  test('PRODUCT-01 Verify All Products Are Listed With Correct Prices', async ({ step, inventoryPage }) => {
    await step('Check the six product names', () => expect(inventoryPage.names).toHaveText(names));
    await step('Check the six product prices', () => expect(inventoryPage.prices).toHaveText(products.map(p => p.price)));
  });

  test('PRODUCT-02 Verify Every Product Has Description Image And Add Button', async ({ step, inventoryPage }) => {
    await step('Check that every product has a description', () => expect(inventoryPage.descriptions).toHaveText(names.map(() => /\S+/)));
    await step('Check that every product has its own image', async () => {
      await expect(inventoryPage.images).toHaveCount(6);
      expect(await inventoryPage.differentImages()).toBe(6);
    });
    await step('Check that every product has an Add to cart button', () => expect(inventoryPage.addButtons).toHaveCount(6));
  });

  test('PRODUCT-03 Verify Products Sort By Name A To Z', async ({ step, inventoryPage }) => {
    await step('Sort by name, Z to A, to change the default order', () => inventoryPage.sortBy('Name (Z to A)'));
    await step('Sort by name, A to Z', () => inventoryPage.sortBy('Name (A to Z)'));
    await step('Check that the names run from A to Z', () => expect(inventoryPage.names).toHaveText(names));
  });

  test('PRODUCT-04 Verify Products Sort By Name Z To A', async ({ step, inventoryPage }) => {
    await step('Sort by name, Z to A', () => inventoryPage.sortBy('Name (Z to A)'));
    await step('Check that the names run from Z to A', () => expect(inventoryPage.names).toHaveText([...names].reverse()));
  });

  test('PRODUCT-05 Verify Products Sort By Price Low To High', async ({ step, inventoryPage }) => {
    await step('Sort by price, low to high', () => inventoryPage.sortBy('Price (low to high)'));
    await step('Check that the prices go up', () => expect(inventoryPage.prices).toHaveText(lowToHigh));
  });

  test('PRODUCT-06 Verify Products Sort By Price High To Low', async ({ step, inventoryPage }) => {
    await step('Sort by price, high to low', () => inventoryPage.sortBy('Price (high to low)'));
    await step('Check that the prices go down', () => expect(inventoryPage.prices).toHaveText([...lowToHigh].reverse()));
  });

  test('PRODUCT-07 Verify Product Can Be Added To Cart', async ({ step, inventoryPage, header }) => {
    await step('Check that the cart starts empty', () => expect(header.cartBadge).toBeHidden());
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Check that the cart icon shows 1', () => expect(header.cartBadge).toHaveText('1'));
    await step('Check that the button now says Remove', () => expect(inventoryPage.removeButton(BACKPACK)).toBeVisible());
  });

  test('PRODUCT-08 Verify All Products Can Be Added To Cart', async ({ step, inventoryPage, header }) => {
    await step('Add all six products to the cart', () => inventoryPage.addToCart(...names));
    await step('Check that the cart icon shows 6', () => expect(header.cartBadge).toHaveText('6'));
    await step('Check that all six buttons say Remove', () => expect(inventoryPage.removeButtons).toHaveCount(6));
  });

  test('PRODUCT-09 Verify Product Can Be Removed On Products Page', async ({ step, inventoryPage, header }) => {
    await step(`Add ${BACKPACK} and ${BIKE_LIGHT} to the cart`, () => inventoryPage.addToCart(BACKPACK, BIKE_LIGHT));
    await step(`Remove ${BACKPACK}`, () => inventoryPage.removeFromCart(BACKPACK));
    await step('Check that the cart icon shows 1', () => expect(header.cartBadge).toHaveText('1'));
    await step('Check that the Add to cart button is back', () => expect(inventoryPage.addButton(BACKPACK)).toBeVisible());
  });

  test('PRODUCT-10 Verify Details Match Products Page', async ({ step, inventoryPage, productPage }) => {
    const description = await step(`Read the description of ${BACKPACK}`, () => inventoryPage.description(BACKPACK).innerText());
    await step(`Open ${BACKPACK} from its name`, () => inventoryPage.openProduct(BACKPACK));
    await step('Check that the details page opens', () => expect(productPage.backButton).toBeVisible());
    await step('Check the name on the details page', () => expect(productPage.name).toHaveText(BACKPACK));
    await step('Check the price on the details page', () => expect(productPage.price).toHaveText('$29.99'));
    await step('Check the description on the details page', () => expect(productPage.description).toHaveText(description));
  });

  test('PRODUCT-11 Verify Details Open From Product Image', async ({ step, inventoryPage, productPage }) => {
    await step(`Click the image of ${BIKE_LIGHT}`, () => inventoryPage.openProductFromImage(BIKE_LIGHT));
    await step('Check that the details page opens', () => expect(productPage.backButton).toBeVisible());
    await step('Check that it is the right product', () => expect(productPage.name).toHaveText(BIKE_LIGHT));
  });

  test('PRODUCT-12 Verify Product Can Be Added And Removed On Details Page', async ({ step, inventoryPage, productPage, header }) => {
    await step(`Open ${BACKPACK} from its name`, () => inventoryPage.openProduct(BACKPACK));
    await step('Add the product to the cart', () => productPage.addToCart());
    await step('Check that the cart icon shows 1', () => expect(header.cartBadge).toHaveText('1'));
    await step('Remove the product from the cart', () => productPage.removeFromCart());
    await step('Check that the cart is empty', () => expect(header.cartBadge).toBeHidden());
  });

  test('PRODUCT-13 Verify Back To Products Button', async ({ step, inventoryPage, productPage, header }) => {
    await step(`Open ${BACKPACK} from its name`, () => inventoryPage.openProduct(BACKPACK));
    await step('Click Back to products', () => productPage.backToProducts());
    await step('Check that the Products page opens', () => expect(header.title).toHaveText('Products'));
  });
});
