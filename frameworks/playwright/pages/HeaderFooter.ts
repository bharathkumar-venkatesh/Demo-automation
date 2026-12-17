import type { Locator, Page } from '@playwright/test';

export type CatalogPageName = 'lazy-load' | 'spinner' | 'slider';

/** The title, cart icon, side menu and footer shared by every page after login. */
export class HeaderFooter {
  readonly title: Locator;
  readonly cartLink: Locator;
  readonly cartBadge: Locator;
  readonly menu: Locator;
  readonly openMenuButton: Locator;
  readonly closeMenuButton: Locator;
  readonly allItemsLink: Locator;
  readonly catalogLink: Locator;
  readonly aboutLink: Locator;
  readonly logoutLink: Locator;
  readonly resetLink: Locator;
  readonly copyright: Locator;

  constructor(private readonly page: Page) {
    this.title = page.getByTestId('title');
    this.cartLink = page.getByTestId('shopping-cart-link');
    this.cartBadge = page.getByTestId('shopping-cart-badge');
    this.menu = page.locator('.bm-menu-wrap');
    this.openMenuButton = page.locator('#react-burger-menu-btn');
    this.closeMenuButton = page.locator('#react-burger-cross-btn');
    this.allItemsLink = page.getByTestId('inventory-sidebar-link');
    this.catalogLink = page.getByTestId('dynamic-catalog-sidebar-link');
    this.aboutLink = page.getByTestId('about-sidebar-link');
    this.logoutLink = page.getByTestId('logout-sidebar-link');
    this.resetLink = page.getByTestId('reset-sidebar-link');
    this.copyright = page.getByTestId('footer-copy');
  }

  socialLink(name: 'x' | 'facebook' | 'linkedin') {
    return this.page.getByTestId(`social-${name}`);
  }

  async openCart() {
    await this.cartLink.click();
    await this.page.waitForURL('**/cart.html');
  }

  async openMenu() {
    await this.openMenuButton.click();
  }

  async closeMenu() {
    await this.closeMenuButton.click();
  }

  async logout() {
    await this.openMenu();
    await this.logoutLink.click();
  }

  async resetAppState() {
    await this.openMenu();
    await this.resetLink.click();
  }

  async openCatalogPage(name: CatalogPageName) {
    await this.openMenu();
    await this.catalogLink.click();
    await this.page.getByTestId(`dynamic-catalog-${name}-link`).click();
  }
}
