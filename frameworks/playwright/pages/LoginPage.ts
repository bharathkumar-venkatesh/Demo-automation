import type { Locator, Page } from '@playwright/test';
import { PASSWORD } from '../data/shop';

export class LoginPage {
  readonly username: Locator;
  readonly password: Locator;
  readonly loginButton: Locator;
  readonly error: Locator;
  readonly closeErrorButton: Locator;

  constructor(private readonly page: Page) {
    this.username = page.getByTestId('username');
    this.password = page.getByTestId('password');
    this.loginButton = page.getByTestId('login-button');
    this.error = page.getByTestId('error');
    this.closeErrorButton = page.getByTestId('error-button');
  }

  async open(path = '/') {
    await this.page.goto(path);
  }

  async login(username: string, password = PASSWORD) {
    await this.username.fill(username);
    await this.password.fill(password);
    await this.loginButton.click();
  }
}
