# SauceDemo Robot Framework Testing Project

## 1. Project Information

- **Application Under Test:** https://www.saucedemo.com/
- **Testing tool:** Robot Framework
- **Browser automation library:** Browser Library (Playwright)
- **Programming language:** Robot Framework
- **Browser:** Chromium
- **Project type:** End-to-end UI testing

## 2. Group Information

| Member name |	Responsibility |
|---|---|
| Yun-Ting | Playwright automation + README, test run Taru's work |
| Taru | Robot Framework automation + README, test run Yun-Ting's work |

### Contribution Tracking

Each member should:
1. Create their own Git branch.
2. Make meaningful commits under their own GitHub account.
3. Open a Pull Request.
4. Ask another group member to review the changes.
5. Merge only after review.

Do not share GitHub passwords or personal access tokens.

## 3. Test Strategy

### 3.1 Test Objectives

- Verify that valid users can log in successfully.
- Verify that invalid credentials are rejected and error messages are displayed.
- Verify that a product can be added to the shopping cart.
- Verify that the shopping cart displays the correct product and quantity.

### 3.2 Test Scope

**In scope**
- Login: valid credentials and invalid credentials.
- Shopping cart: adding products and verifying cart contents.

**Out of scope**
- Real payment processing (the website is a demo).
- Security penetration testing.
- Load and performance testing.
- Testing real customer data or real purchases.

### 3.3 Test Approach

- End-to-end browser testing using Robot Framework and Browser Library.
- Browser Library uses Playwright for browser automation.
- Positive testing: verify that expected valid user journeys succeed.
- Negative testing: verify that invalid credentials are rejected.
- Reusable keywords are stored in separate resource files to avoid repeating code.
- Use stable selectors such as IDs and data-test attributes where available.
- Use assertions to verify that the actual results match the expected results.
- Test cases are organised according to the original test plan.

### 3.4 Test Environment

- Website: https://www.saucedemo.com/
- Testing tool: Robot Framework
- Browser automation: Browser Library (Playwright)
- Browser: Chromium
- Execution environment: Local computer / VS Code
- Programming language: Robot Framework

### 3.5 Test data

| Scenario | Username | Password | Expected result |
|---|---|---|---|
| Standard user | standard_user | secret_sauce | Login succeeds |
| Invalid username | random_user |	secret_sauce | Error is displayed |
| Invalid password | standard_user | abcd | Error is displayed |
|Invalid username and password |	random_user | abcd | Error is displayed |

Shopping cart test data:
- Product: Sauce Labs Backpack
- Expected cart quantity: 1
- Expected button text after adding: Remove

These are public demo test credentials and sample test values, not real personal information.

### 3.6 Entry criteria

- Python is installed.
- Robot Framework is installed.
- Browser Library is installed.
- Required browser dependencies are installed.
- SauceDemo is reachable.
- Test data is available.
- Project dependencies are configured.

### 3.7 Exit criteria

- All planned tests have been executed.
- Test results and any failures have been reviewed.
- Failed tests have been investigated and documented.
- The group has reviewed the Robot Framework execution report.

## 4. Project Structure
```text
robot-framework-project/
│
├── tests/
│   ├── login.robot
│   └── productpage.robot
│
├── resources/
│   ├── common_keywords.robot
│   └── variables.robot
│
├── .gitignore
└── README.md
```

File descriptions:
- login.robot: Contains login test cases.
- productpage.robot: Contains product and shopping cart test cases.
- common_keywords.robot: Contains reusable browser actions and verification keywords.
- variables.robot: Contains shared variables, including URL and test credentials.

## 5. Installation

Requirements:
Python 3.x
pip
Robot Framework
Robot Framework Browser Library
Node.js (required by Browser Library)

Open the project folder in VS Code and open the terminal.

Install Robot Framework:

```bash
pip install robotframework


Install Browser Library:

bash
pip install robotframework-browser


Initialize Browser Library:

bash
rfbrowser init
```

### 6. Execute the Test Suite

Run all tests:

```bash
robot tests/
```

Run login tests only:

```bash
robot tests/login.robot
```

Run product and shopping cart tests only:

```bash
robot tests/productpage.robot
```

Run a specific test case:

```bash
robot --test "TC-10 Add Product To Cart" tests/productpage.robot
```
### Test reports

Robot Framework automatically generates the following files after execution:

report.html: Summary of test execution.
log.html: Detailed execution log, including keywords and error messages.
output.xml: Machine-readable test execution results.

Open log.html in a browser to inspect individual test cases, executed keywords, and error messages.

## 7. Test Case Summary
| Test ID | Test scenario | Type | Expected result |
|---|---|---|---|
| TC-01	| Successful login | Positive | Products page is displayed |
| TC-04 | Invalid login credentials | Negative | Appropriate error message is displayed |
| TC-10 | Add product to cart | Positive | Button changes to Remove and cart badge displays 1 |

The test IDs correspond to the original project test plan.

## 8. Keyword-Based Approach

This project uses reusable Robot Framework keywords to organise browser interactions and reduce duplicated code.

common_keywords.robot

Contains reusable actions such as:

Open Login Page
Enter Username
Enter Password
Enter Invalid Username
Enter Invalid Password
Click Login Button
Verify Invalid Login Error
Login To Swag Labs
Click Add To Cart
Verify Product Added To Cart
variables.robot

Contains shared variables such as:

${BASE_URL}
${USERNAME}
${PASSWORD}
${INVALID_USER}
${INVALID_PASSWORD}
Test cases call these keywords to perform actions and verify expected results.

## 9. Notes and Limitations
- SauceDemo is a demonstration website. The checkout flow does not represent a real payment.
- Browser Library uses Playwright underneath to interact with the browser.
- Robot Framework and Playwright Test are separate automation frameworks, even though they can both use Playwright browser automation.
- Test results may change if the demo website changes. Review selectors and expected text if a test fails.
- This project is developed as part of a group testing assignment.
- The test suite should be expanded and reviewed as additional test scenarios are implemented.