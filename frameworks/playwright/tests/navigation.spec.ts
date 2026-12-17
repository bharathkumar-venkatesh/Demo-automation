import { test, expect } from '../fixtures/test';
import { BACKPACK, users } from '../data/shop';

test.describe('Menu Footer And Dynamic Catalog', () => {
  test.beforeEach(async ({ step, loginPage }) => {
    await step('Open the shop login page', () => loginPage.open());
    await step('Log in as standard_user', () => loginPage.login(users.standard));
  });

  test('MENU-01 Verify Menu Opens And Closes', async ({ step, header }) => {
    await step('Open the menu', () => header.openMenu());
    await step('Check that the menu is open', () => expect(header.menu).toHaveAttribute('aria-hidden', 'false'));
    await step('Close the menu', () => header.closeMenu());
    await step('Check that the menu is closed', () => expect(header.menu).toHaveAttribute('aria-hidden', 'true'));
  });

  test('MENU-02 Verify All Items Link Opens Products', async ({ step, header }) => {
    await step('Open the cart', () => header.openCart());
    await step('Open the menu', () => header.openMenu());
    await step('Click All Items', () => header.allItemsLink.click());
    await step('Check that the Products page opens', () => expect(header.title).toHaveText('Products'));
  });

  test('MENU-03 Verify About Link Address', async ({ step, header }) => {
    await step('Open the menu', () => header.openMenu());
    await step('Check that About points to saucelabs.com', () => expect(header.aboutLink).toHaveAttribute('href', 'https://saucelabs.com/'));
  });

  test('MENU-04 Verify Reset App State Empties Cart', async ({ step, inventoryPage, header }) => {
    await step(`Add ${BACKPACK} to the cart`, () => inventoryPage.addToCart(BACKPACK));
    await step('Check that the cart icon shows 1', () => expect(header.cartBadge).toHaveText('1'));
    await step('Click Reset App State in the menu', () => header.resetAppState());
    await step('Check that the cart is empty', () => expect(header.cartBadge).toBeHidden());
  });

  test('FOOTER-01 Verify Social Links And Copyright', async ({ step, header }) => {
    await step('Check the X link', () => expect(header.socialLink('x')).toHaveAttribute('href', 'https://x.com/saucelabs'));
    await step('Check the Facebook link', () => expect(header.socialLink('facebook')).toHaveAttribute('href', 'https://www.facebook.com/saucelabs'));
    await step('Check the LinkedIn link', () => expect(header.socialLink('linkedin')).toHaveAttribute('href', 'https://www.linkedin.com/company/sauce-labs/'));
    await step('Check the copyright text', () => expect(header.copyright).toContainText('Sauce Labs. All Rights Reserved.'));
  });

  test('CATALOG-01 Verify Lazy Load Shows More Products On Scroll', async ({ step, header, catalogPage }) => {
    await step('Open Dynamic Catalog, Lazy Load', () => header.openCatalogPage('lazy-load'));
    await step('Check that the Lazy Load page opens', () => expect(header.title).toHaveText('Dynamic Catalog - Lazy Load'));
    const before = await step('Count the products that are loaded', async () => {
      await expect(catalogPage.lazyNames.first()).toBeVisible();
      return catalogPage.lazyNames.count();
    });
    await step('Scroll to the bottom of the page', () => catalogPage.scrollToBottom());
    await step('Check that more products are loaded', () => expect.poll(() => catalogPage.lazyNames.count()).toBeGreaterThan(before));
  });

  test('CATALOG-02 Verify Spinner Is Replaced By Products', async ({ step, header, catalogPage }) => {
    await step('Open Dynamic Catalog, Spinner', () => header.openCatalogPage('spinner'));
    await step('Check that the spinner is shown', () => expect(catalogPage.spinner).toBeVisible());
    await step('Check that the spinner goes away', () => expect(catalogPage.spinner).toBeHidden({ timeout: 10_000 }));
    await step('Check that six products are shown', () => expect(catalogPage.spinnerNames).toHaveCount(6));
  });

  test('CATALOG-03 Verify Slider Dot Opens Its Slide', async ({ step, header, catalogPage }) => {
    await step('Open Dynamic Catalog, Slider', () => header.openCatalogPage('slider'));
    await step(`Click the fifth dot and check that ${BACKPACK} is shown`, async () => {
      // The slider also moves by itself, so a slide change can land right after the click.
      // The total time limit is shorter than the slider needs to reach this slide alone.
      await expect(async () => {
        await catalogPage.clickDot(5);
        await expect(catalogPage.slideName).toHaveText(BACKPACK, { timeout: 1000 });
      }).toPass({ timeout: 4000 });
    });
  });

  test('CATALOG-04 Verify Slider Moves By Itself', async ({ step, header, catalogPage }) => {
    await step('Open Dynamic Catalog, Slider', () => header.openCatalogPage('slider'));
    const first = await step('Read the product on the current slide', () => catalogPage.slideName.innerText());
    await step('Wait for the slide to change without a click', () => expect(catalogPage.slideName).not.toHaveText(first, { timeout: 10_000 }));
  });
});
