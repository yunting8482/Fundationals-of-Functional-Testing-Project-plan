# SauceDemo Robot Framework Testing Project

## 1. Project Information

- **Application Under Test:** https://www.saucedemo.com/
- **Testing tool:** Robot Framework
- **Browser automation library:** Browser Library (Playwright)
- **Programming language:** Python / Robot Framework
- **Browser:** Chromium
- **Project type:** End-to-end UI testing

## 2. Group Information

| Member name |	Responsibility |
|---|---|
| Yun-Ting | Playwright implementation and review of Robot Framework tests |
| Taru | 	Robot Framework implementation and review of Playwright tests |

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
- Verify that invalid credentials are rejected and appropriate error messages are displayed.
- Verify that locked-out users cannot log in.
- Verify that the product listing displays the expected products.
- Verify that a product can be added to the shopping cart.
- Verify that the shopping cart displays the correct product and quantity.
- Verify that checkout validation prevents users from continuing when required information is missing.
- Verify that users can complete the checkout process successfully.

### 3.2 Test Scope

**In scope**
- Login: valid credentials, invalid credentials and locked-out users.
- Product listing: verify that the expected products are displayed.
- Shopping cart: adding products and verifying cart contents.
- Checkout: validation of missing information.
- Checkout: successful completion of the checkout process.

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
- Programming language: Python / Robot Framework

### 3.5 Test data

| Scenario | Username | Password | Expected result |
|---|---|---|---|
| Standard user | `standard_user` | `secret_sauce` | Login succeeds |
| Invalid username | `random_user` |	`secret_sauce` | Valid error is displayed |
| Invalid password | `standard_user` | `abcd` | Valid error is displayed |
| Invalid username and password |	`random_user` | abcd | Valid error is displayed |
| Locked-out username and password |	`locked_out_user` | `secret_sauce` | Valid error is displayed |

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

- All selected test cases have been executed.
- Test results and any failures have been reviewed.
- Failed tests have been investigated and documented.
- The group has reviewed the Robot Framework execution report.

## 4. Project Structure
```text
Fundationals-of-Functional-Testing-Project-plan/
│
├── Playwright-project-updated/
│   └── ...
│
├── robot-framework-project/
│   ├── tests/
│   │   ├── login.robot
│   │   └── productpage.robot
│   │
│   ├── resources/
│   │   ├── common_keywords.robot
│   │   └── variables.robot
│   │
│   ├── results/
│   │
|   ├── requirements.txt
│   │
│   └── README.md
│
├── .gitignore
└── README.md
```

File descriptions:
- **tests/login.robot:** Contains login test cases, including successful login and invalid credential scenarios.
- **tests/productpage.robot:** Contains product and shopping cart test cases.
- **resources/common_keywords.robot:** Contains reusable browser actions and verification keywords.
- **resources/variables.robot:** Contains shared variables, including URL and test credentials.
- **results/:** Directory where Robot Framework test execution reports and output files are saved.
- **README.md:** Contains installation instructions, test execution commands and project documentation.

The **.gitignore** file is located in the main repository folder and contains ignore rules for both projects.

## 5. Installation

### 5.1 Prerequisites
The following software must be installed before running the tests:

- **Python 3:** Required to install and run Robot Framework.
- **Node.js (LTS):** Required by Browser Library.
- **pip:** Python package installer (normally included with Python).
- **Visual Studio Code:** Recommended for viewing and editing the project.

Download the software from the official websites:

- Python: https://www.python.org/downloads/
- Node.js: https://nodejs.org/
- Visual Studio Code: https://code.visualstudio.com/

### 5.2 Download the project

Clone the GitHub repository:

```bash
git clone https://github.com/yunting8482/Fundationals-of-Functional-Testing-Project-plan.git
```

Navigate to the Robot Framework project folder:

```bash
cd Fundationals-of-Functional-Testing-Project-plan/robot-framework-project
```

Alternatively, download the repository as a ZIP file from GitHub, extract it and open the robot-framework-project folder in Visual Studio Code.

### 5.3 Create a Python virtual environment

A virtual environment keeps the Robot Framework dependencies separate from other Python projects.

**Windows (PowerShell):**

```bash
python -m venv .venv
.venv\Scripts\Activate.ps1
```

**MacOS**

```bash
python3 -m venv .venv
source .venv/bin/activate
```
### 5.4 Install project dependencies

```bash
pip install -r requirements.txt
```

### 5.5 Initialise Browser Library

After installing the dependencies, initialise Browser Library:

```bash
rfbrowser init
```

This installs the required browser automation dependencies and browser binaries used by Browser Library.

Chromium is used to execute the automated tests.

## 6. Execute the Test Suite

Make sure you are inside the robot-framework-project folder and that the Python virtual environment is activated before running the tests.

Run all tests:

```bash
robot --outputdir results tests/
```

Run login tests only:

```bash
robot --outputdir results tests/login.robot
```

Run product and shopping cart tests only:

```bash
robot --outputdir results tests/productpage.robot
```

Run a specific test case:

```bash
robot --outputdir results --test "TC-10 Add Product to Cart" tests/productpage.robot
```
### Test reports

Robot Framework automatically generates the following files after execution:

- **report.html:** Summary of test execution.
- **log.html:** Detailed execution log, including keywords and error messages.
- **output.xml:** Machine-readable test execution results.

All generated files are saved in the results/ folder.

Open results/report.html to view the test summary or results/log.html to inspect individual test cases, executed keywords and error messages.

The results folder is reused when tests are executed again. Previous results may be overwritten.

## 7. Test Case Summary
| Test ID | Test scenario | Type | Expected result |
|---|---|---|---|
| TC-01	| Successful login | Positive | Products page is displayed |
| TC-03 | Locked-out User Cannot Log In | Negative | Appropriate error message is displayed |
| TC-04a | Invalid Login With Invalid Username | Negative | Appropriate error message is displayed |
| TC-04b | Invalid Login With Invalid Password | Negative | Appropriate error message is displayed |
| TC-04c | Invalid Login With Invalid Username And Invalid Password | Negative | Appropriate error message is displayed |
| TC-10 | Add product to cart | Positive | Button changes to Remove and cart badge displays 1 |
| TC-14 | Checkout with Missing Information | Negative | Appropriate error message is displayed |
| TC-16 | Complete Checkout | Positive | Appropriate confirmation message is displayed |
| TC-18 | Verify Product Listing | Positive | Exactly six product elements are displayed |

The test IDs correspond to the original project test plan.

## 8. Keyword-Based Approach

This project uses reusable Robot Framework keywords to organise browser interactions and reduce duplicated code.

**common_keywords.robot**

Contains reusable actions such as:

- Open Login Page  
- Enter Username  
- Enter Password  
- Enter Invalid Username  
- Enter Invalid Password  
- Enter Locked-Out Username  
- Click Login Button  
- Verify Invalid Login Error 
- Verify Locked-Out Error
- Login To Swag Labs  
- Click Add To Cart  
- Verify Product Added To Cart  
- Verify Product Listing
- Open Shopping Cart
- Click Checkout
- Enter Empty Checkout Information
- Click Continue
- Verify First Name Required Error
- Verify Checkout Overview
- Enter Checkout Information
- Click Finish
- Verify Order Confirmation

**variables.robot**  

Contains shared variables such as:

- ${BASE_URL}  
- ${USERNAME}  
- ${PASSWORD}  
- ${INVALID_USER}  
- ${INVALID_PASSWORD}
- ${LOCKED_OUT_USER}  
- ${EMPTY}
- ${FIRST_NAME}
- ${LAST_NAME}
- ${POSTAL_CODE}

Test cases use these keywords and variables to perform browser interactions and verify that the actual results match the expected results.

## 9. Notes and Limitations
- SauceDemo is a demonstration website. The checkout flow does not represent a real payment.
- Browser Library uses Playwright underneath to interact with the browser.
- Robot Framework and Playwright Test are separate automation frameworks, even though they can both use Playwright browser automation.
- Test results may change if the demo website changes. Review selectors and expected text if a test fails.
- This project is developed as part of a group testing assignment.
- The test suite may be expanded with additional test scenarios in the future.
