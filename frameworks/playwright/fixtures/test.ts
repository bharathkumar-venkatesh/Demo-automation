import { test as base, expect } from '@playwright/test';
import { LoginPage } from '../pages/LoginPage';
import { HeaderFooter } from '../pages/HeaderFooter';
import { InventoryPage } from '../pages/InventoryPage';
import { ProductPage } from '../pages/ProductPage';
import { CartPage } from '../pages/CartPage';
import { CheckoutPage } from '../pages/CheckoutPage';
import { CatalogPage } from '../pages/CatalogPage';

type Fixtures = {
  /** Runs one test step, and logs it to the console and the HTML report. */
  step: <T>(message: string, action: () => T | Promise<T>) => Promise<T>;
  /** Passes while a known defect is present. Fails once the defect is fixed. */
  knownDefect: (message: string, correctBehaviour: () => void | Promise<void>) => Promise<void>;
  loginPage: LoginPage;
  header: HeaderFooter;
  inventoryPage: InventoryPage;
  productPage: ProductPage;
  cartPage: CartPage;
  checkoutPage: CheckoutPage;
  catalogPage: CatalogPage;
};

export const test = base.extend<Fixtures>({
  step: async ({}, use, testInfo) => {
    const id = testInfo.title.split(' ')[0];
    let number = 0;
    await use(async (message, action) => {
      const line = `Step ${++number}: ${message}`;
      console.log(`[${id}] ${line}`);
      return base.step(line, async () => action());
    });
  },

  knownDefect: async ({ step }, use, testInfo) => {
    await use((message, correctBehaviour) =>
      step(`Check known defect: ${message}`, async () => {
        try {
          await correctBehaviour();
        } catch (error) {
          // Only a failed check proves the defect. Any other error is a real test failure.
          if (!(error instanceof Error) || !('matcherResult' in error)) throw error;
          testInfo.annotations.push({ type: 'known defect', description: message });
          return;
        }
        throw new Error(`This defect looks fixed, so turn this into a normal test: ${message}`);
      }),
    );
  },

  loginPage: async ({ page }, use) => use(new LoginPage(page)),
  header: async ({ page }, use) => use(new HeaderFooter(page)),
  inventoryPage: async ({ page }, use) => use(new InventoryPage(page)),
  productPage: async ({ page }, use) => use(new ProductPage(page)),
  cartPage: async ({ page }, use) => use(new CartPage(page)),
  checkoutPage: async ({ page }, use) => use(new CheckoutPage(page)),
  catalogPage: async ({ page }, use) => use(new CatalogPage(page)),
});

export { expect };
