import type { Locator, Page } from '@playwright/test';

/** The Dynamic Catalog pages: lazy load, spinner and slider. */
export class CatalogPage {
  readonly lazyNames: Locator;
  readonly spinner: Locator;
  readonly spinnerNames: Locator;
  readonly slideName: Locator;

  constructor(private readonly page: Page) {
    this.lazyNames = page.locator('[data-test^="lazy-load-item-"][data-test$="-name"]');
    this.spinner = page.getByTestId('dynamic-catalog-spinner');
    this.spinnerNames = page.locator('[data-test^="spinner-item-"][data-test$="-name"]');
    this.slideName = page.getByTestId('dynamic-catalog-slider-item-name');
  }

  /** Dots are numbered from 1, as the user sees them. */
  async clickDot(number: number) {
    await this.page.getByTestId(`dynamic-catalog-slider-dot-${number - 1}`).click();
  }

  async scrollToBottom() {
    await this.page.evaluate(() => window.scrollTo(0, document.body.scrollHeight));
  }
}
