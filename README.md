# SauceDemo test automation

63 test cases for the public practice shop [saucedemo.com](https://www.saucedemo.com/), automated twice: in Playwright (TypeScript) and in Robot Framework (Python). Both suites use the page object model and share the same test IDs, names and steps.

See [TEST_CASES.md](TEST_CASES.md) for the full list with expected results.

## Run the Playwright tests

```
npm ci
npx playwright install chromium
npm test
```

| To do this | Run this |
|---|---|
| Run one test | `npx playwright test -g "CHECKOUT-01"` |
| Run everything except known defects | `npx playwright test --grep-invert @known-defect` |
| Watch the browser | `npx playwright test --headed --workers=1` |
| Open the last report | `npx playwright show-report` |
| Check the TypeScript types | `npm run typecheck` |

## Run the Robot Framework tests

You need Python and Chrome. To use Edge, add `--variable BROWSER:edge`.

```
python -m pip install -r requirements.txt
python -m robot --outputdir results frameworks/robot/tests
```

| To do this | Run this |
|---|---|
| Run in parallel | `python -m pabot.pabot --command python -m robot --end-command --testlevelsplit --processes 4 --outputdir results frameworks/robot/tests` |
| Run one test | `python -m robot --outputdir results --test "CHECKOUT-01*" frameworks/robot/tests` |
| Run everything except known defects | `python -m robot --outputdir results --exclude known-defect frameworks/robot/tests` |
| Watch the browser | `python -m robot --outputdir results --variable HEADLESS:False frameworks/robot/tests` |

## Step logs

Every test logs its steps as it runs:

```
[CHECKOUT-01] Step 5: Start the checkout
[CHECKOUT-01] Step 6: Enter the customer details and continue
[CHECKOUT-01] Step 7: Check that the total with tax is $32.39
```

- **Playwright** shows them in the console and in the HTML report.
- **Robot Framework** shows them in the console and in `log.html`. Pabot hides them from the console, so use `python -m robot` to watch them live.

## Project structure

| What | Playwright | Robot Framework |
|---|---|---|
| Tests | `frameworks/playwright/tests` | `frameworks/robot/tests` |
| Page objects | `frameworks/playwright/pages` | `frameworks/robot/pages` |
| Test data | `frameworks/playwright/data` | `frameworks/robot/data` |
| Step logging and shared helpers | `frameworks/playwright/fixtures` | `frameworks/robot/resources` |

## How the tests are built

- Locators live only in the page objects. Tests read as a list of steps.
- No fixed sleeps. Every step waits for the condition it needs.
- Each test uses its own browser session, so tests can run in parallel and in any order.
- Known defects have their own tests. Each one passes while the defect is present and fails once it is fixed.
- A failed Playwright test keeps its trace and screenshot. CI uploads the reports from both suites.
- CI retries a failed Playwright test once and reports it as flaky if the retry passes.

[index.html](index.html) is my portfolio page. It includes a small tool that sorts a failing test log by likely cause.
