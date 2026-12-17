import { test, expect } from '../fixtures/test';
import { PASSWORD, protectedPages, users } from '../data/shop';

test.describe('Login And Access', () => {
  test.beforeEach(async ({ step, loginPage }) => {
    await step('Open the shop login page', () => loginPage.open());
  });

  test('LOGIN-01 Verify Login With Valid Credentials', async ({ step, loginPage, header, inventoryPage }) => {
    await step('Log in as standard_user', () => loginPage.login(users.standard));
    await step('Check that the Products page opens', () => expect(header.title).toHaveText('Products'));
    await step('Check that six products are shown', () => expect(inventoryPage.cards).toHaveCount(6));
  });

  const refused = [
    { name: 'LOGIN-02 Verify Login Is Refused For Locked Out User', user: users.lockedOut, password: PASSWORD, message: 'Epic sadface: Sorry, this user has been locked out.' },
    { name: 'LOGIN-03 Verify Login Is Refused With Wrong Password', user: users.standard, password: 'wrong_password', message: 'Epic sadface: Username and password do not match any user in this service' },
    { name: 'LOGIN-04 Verify Login Is Refused For Unknown User', user: 'unknown_user', password: PASSWORD, message: 'Epic sadface: Username and password do not match any user in this service' },
    { name: 'LOGIN-05 Verify Login Is Refused Without Username', user: '', password: PASSWORD, message: 'Epic sadface: Username is required' },
    { name: 'LOGIN-06 Verify Login Is Refused Without Password', user: users.standard, password: '', message: 'Epic sadface: Password is required' },
    { name: 'LOGIN-07 Verify Login Is Refused With Empty Form', user: '', password: '', message: 'Epic sadface: Username is required' },
  ];

  for (const { name, user, password, message } of refused) {
    test(name, async ({ page, step, loginPage }) => {
      await step(`Try to log in with username "${user}" and password "${password}"`, () => loginPage.login(user, password));
      await step(`Check the error message: ${message}`, () => expect(loginPage.error).toHaveText(message));
      await step('Check that the login page is still open', () => expect(page).toHaveURL('/'));
    });
  }

  test('LOGIN-08 Verify Login Error Can Be Closed', async ({ step, loginPage }) => {
    await step('Submit the empty login form', () => loginPage.login('', ''));
    await step('Check that an error is shown', () => expect(loginPage.error).toBeVisible());
    await step('Close the error', () => loginPage.closeErrorButton.click());
    await step('Check that the error is gone', () => expect(loginPage.error).toBeHidden());
  });

  test('LOGIN-09 Verify Password Is Masked', async ({ step, loginPage }) => {
    await step('Check that the password field hides its text', () => expect(loginPage.password).toHaveAttribute('type', 'password'));
  });

  test('LOGIN-10 Verify Logout Returns To Login Page', async ({ page, step, loginPage, header }) => {
    await step('Log in as standard_user', () => loginPage.login(users.standard));
    await step('Log out from the menu', () => header.logout());
    await step('Check that the login page is open', async () => {
      await expect(loginPage.loginButton).toBeVisible();
      await expect(page).toHaveURL('/');
    });
  });

  test('LOGIN-11 Verify Back Button After Logout Does Not Open Products', async ({ page, step, loginPage, header, inventoryPage }) => {
    await step('Log in as standard_user', () => loginPage.login(users.standard));
    await step('Log out from the menu', () => header.logout());
    await step('Press the browser Back button', () => page.goBack());
    await step('Check that access is refused', () =>
      expect(loginPage.error).toHaveText("Epic sadface: You can only access '/inventory.html' when you are logged in."));
    await step('Check that no products are shown', () => expect(inventoryPage.cards).toHaveCount(0));
  });

  test('LOGIN-12 Verify Protected Pages Need Login', async ({ step, loginPage }) => {
    for (const path of protectedPages) {
      await step(`Open ${path} without logging in and check that access is refused`, async () => {
        await loginPage.open(path);
        await expect(loginPage.error).toHaveText(`Epic sadface: You can only access '${path}' when you are logged in.`);
      });
    }
  });
});
