import type { Locator, Page } from '@playwright/test';

/** The three checkout screens: your information, overview and complete. */
export class CheckoutPage {
  readonly firstName: Locator;
  readonly lastName: Locator;
  readonly postalCode: Locator;
  readonly error: Locator;
  readonly closeErrorButton: Locator;
  readonly continueButton: Locator;
  readonly cancelButton: Locator;
  readonly itemNames: Locator;
  readonly payment: Locator;
  readonly delivery: Locator;
  readonly itemTotal: Locator;
  readonly tax: Locator;
  readonly total: Locator;
  readonly finishButton: Locator;
  readonly thankYou: Locator;
  readonly backHomeButton: Locator;
  readonly pdfButton: Locator;

  constructor(private readonly page: Page) {
    this.firstName = page.getByTestId('firstName');
    this.lastName = page.getByTestId('lastName');
    this.postalCode = page.getByTestId('postalCode');
    this.error = page.getByTestId('error');
    this.closeErrorButton = page.getByTestId('error-button');
    this.continueButton = page.getByTestId('continue');
    this.cancelButton = page.getByTestId('cancel');
    this.itemNames = page.getByTestId('inventory-item-name');
    this.payment = page.getByTestId('payment-info-value');
    this.delivery = page.getByTestId('shipping-info-value');
    this.itemTotal = page.getByTestId('subtotal-label');
    this.tax = page.getByTestId('tax-label');
    this.total = page.getByTestId('total-label');
    this.finishButton = page.getByTestId('finish');
    this.thankYou = page.getByTestId('complete-header');
    this.backHomeButton = page.getByTestId('back-to-products');
    this.pdfButton = page.getByTestId('generate-pdf-order');
  }

  async enterDetails(details: { firstName: string; lastName: string; postalCode: string }) {
    await this.firstName.fill(details.firstName);
    await this.lastName.fill(details.lastName);
    await this.postalCode.fill(details.postalCode);
    await this.continueButton.click();
  }

  async cancel() {
    await this.cancelButton.click();
  }

  async finish() {
    await this.finishButton.click();
  }

  async downloadPdf() {
    const download = this.page.waitForEvent('download');
    await this.pdfButton.click();
    return download;
  }
}
