import type { Locator, Page } from '@playwright/test';

export type SortOption =
  | 'Name (A to Z)'
  | 'Name (Z to A)'
  | 'Price (low to high)'
  | 'Price (high to low)';

export class InventoryPage {
  readonly cards: Locator;
  readonly names: Locator;
  readonly prices: Locator;
  readonly descriptions: Locator;
  readonly images: Locator;
  readonly addButtons: Locator;
  readonly removeButtons: Locator;
  readonly sortMenu: Locator;

  constructor(page: Page) {
    this.cards = page.getByTestId('inventory-item');
    this.names = page.getByTestId('inventory-item-name');
    this.prices = page.getByTestId('inventory-item-price');
    this.descriptions = page.getByTestId('inventory-item-desc');
    this.images = this.cards.locator('img');
    this.addButtons = this.cards.getByRole('button', { name: 'Add to cart' });
    this.removeButtons = this.cards.getByRole('button', { name: 'Remove' });
    this.sortMenu = page.getByTestId('product-sort-container');
  }

  card(product: string) {
    return this.cards.filter({ hasText: product });
  }

  description(product: string) {
    return this.card(product).getByTestId('inventory-item-desc');
  }

  addButton(product: string) {
    return this.card(product).getByRole('button', { name: 'Add to cart' });
  }

  removeButton(product: string) {
    return this.card(product).getByRole('button', { name: 'Remove' });
  }

  async addToCart(...products: string[]) {
    for (const product of products) await this.addButton(product).click();
  }

  async removeFromCart(product: string) {
    await this.removeButton(product).click();
  }

  async sortBy(option: SortOption) {
    await this.sortMenu.selectOption({ label: option });
  }

  async openProduct(product: string) {
    await this.card(product).getByTestId('inventory-item-name').click();
  }

  async openProductFromImage(product: string) {
    await this.card(product).locator('img').click();
  }

  /** How many different pictures the products use. */
  async differentImages() {
    const sources = await this.images.evaluateAll(all => all.map(img => img.getAttribute('src')));
    return new Set(sources).size;
  }
}
