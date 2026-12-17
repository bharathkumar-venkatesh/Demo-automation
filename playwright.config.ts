import { defineConfig } from '@playwright/test';

export default defineConfig({
  testDir: './frameworks/playwright',
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  // One retry in CI, so a flaky test is reported as flaky instead of hidden.
  retries: process.env.CI ? 1 : 0,
  reporter: [['list'], ['html', { open: 'never' }]],
  use: {
    baseURL: 'https://www.saucedemo.com',
    testIdAttribute: 'data-test',
    // Set PW_CHANNEL=msedge or chrome to use an installed browser.
    channel: process.env.PW_CHANNEL || undefined,
    trace: 'retain-on-failure',
    screenshot: 'only-on-failure',
  },
});
