# Fundamentals of Functional Testing – Group 9

This repository contains the group assignment for the Fundamentals of Functional Testing course at Laurea University of Applied Sciences.

The objective is to design, implement, execute and evaluate automated functional tests based on the group's approved Test Plan.

### Application Under Test: SauceDemo

The assignment uses two different browser automation approaches:

- Robot Framework + Browser Library (Playwright)
- TypeScript + Playwright Test

Both projects are maintained in this repository and are based on the same original Test Plan.

## 1. Project Objectives

The main objectives are to:

- Design functional test cases based on the application.
- Implement automated tests using two different automation frameworks.
- Verify positive and negative application workflows.
- Execute automated tests and evaluate the results.
- Practise reusable test architecture and maintainable automation code.
- Develop collaboration and version control skills using GitHub.
- Gain practical experience with both Robot Framework and Playwright.

## 2. Automation Projects

The repository contains two separate automation projects.

### 2.1 TypeScript + Playwright Test

**Folder:** Playwright-project-updated/

- Framework: Playwright Test
- Programming language: TypeScript
- Browser: Chromium
- Approach: Page Object Model (POM)

The Playwright project separates page interactions, test scenarios and test data into different files.

The documented test coverage includes:

- Login with valid credentials.
- Login with invalid credentials.
- Locked-out user.
- Login with empty fields.
- Product catalogue verification.
- Product sorting.
- Adding products to the cart.
- Successful checkout.
- Checkout validation.

For installation, execution instructions and detailed test documentation, see Playwright README.

### 2.2 Robot Framework + Browser Library

**Folder:** robot-framework-project/

- Framework: Robot Framework
- Browser automation: Browser Library (Playwright)
- Language: Python / Robot Framework
- Browser: Chromium
- Approach: Keyword-driven testing

The Robot Framework project uses reusable keywords and shared variables to organise browser interactions and test scenarios.

**Implemented test coverage:**

- Successful login.
- Invalid login credentials.
- Locked-out user.
- Product listing verification.
- Adding a product to the shopping cart.
- Checkout validation with missing information.
- Successful checkout.

During development, all nine implemented test cases or scenario variations passed.

For installation, execution instructions and detailed test documentation, see Robot Framework README.

## 3. Original Test Plan and Expanded Coverage

The original Test Plan identified three initial automation candidates:

| Test ID |	Test scenario |
|---|---|
| TC-01	| Login with valid credentials |
| TC-04| Login with incorrect credentials |
| TC-10 | Add a product to the cart |

Following teacher feedback, the group expanded the automation coverage to include additional functional scenarios.

The Robot Framework implementation currently covers:

| Test ID |	Test scenario |
|---|---|
| TC-01 | Successful login |
| TC-03 |	Locked-out user cannot log in |
| TC-04a–c |	Invalid login variations |
| TC-10	| Add product to cart |
| TC-14 | Checkout with missing information |
| TC-16 | Complete checkout |
| TC-18 | Verify product listing |

TC-04 is expanded into three automated variations (TC-04a, TC-04b and TC-04c) in the Robot Framework implementation. The Playwright implementation documents the incorrect-credentials scenario as one test case.

The Playwright project documents additional scenarios involving product sorting.

Both automation projects are intended to support the same overall Test Plan, although their implemented test coverage may differ.

## 4. Test Strategy

The project focuses on functional end-to-end testing.

**Positive testing**

- Verify that valid login credentials work.
- Verify that products are displayed correctly.
- Verify that products can be added to the cart.
- Verify that checkout can be completed successfully.

**Negative testing**

- Verify that invalid login credentials are rejected.
- Verify that locked-out users cannot log in.
- Verify that missing checkout information produces validation errors.

**Automation approach**

- Use Robot Framework and Browser Library for keyword-driven automation.
- Use TypeScript and Playwright Test with the Page Object Model.
- Use reusable components to reduce duplicated code.
- Use assertions to compare actual and expected results.
- Review test reports and investigate failures.

## 5. Repository Structure

```text
Fundationals-of-Functional-Testing-Project-plan/
│
├── robot-framework-project/
│   ├── tests/
│   ├── resources/
│   ├── results/
│   ├── requirements.txt
│   └── README.md
│
├── Playwright-project-updated/
│   ├── tests/
│   ├── pages/
│   ├── test-data/
│   ├── playwright.config.ts
│   ├── package.json
│   └── README.md
│
├── .gitignore
└── README.md
```

Each automation project has its own dependencies, configuration and execution instructions.

## 6. Tools and Technologies

| Tool / Technology	| Purpose |
|---|---|
| Robot Framework |	Keyword-driven test automation |
| Browser Library |	Browser automation using Playwright |
| Python |	Robot Framework environment |
| TypeScript |	Playwright test implementation |
| Playwright Test |	Browser testing framework |
| Node.js and npm |	Playwright project dependencies |
| Visual Studio Code |	Development environment |
| GitHub |	Version control and collaboration |

## 7. Group Collaboration

The group consists of two members:

| Member | Responsibilities |
|---|---|
| Yun-Ting | Playwright implementation and review of Robot Framework tests |
| Taru | Robot Framework implementation and review of Playwright tests|

Following teacher feedback, both members aim to gain experience with both automation approaches rather than working exclusively with one framework.

The group uses GitHub for version control and collaboration.

The collaboration process includes:

1. Creating individual Git branches.
2. Making meaningful commits.
3. Creating Pull Requests.
4. Reviewing each other's changes.
5. Merging reviewed changes into the main branch.
6. Do not share GitHub passwords or personal access tokens.

## 8. Limitations

- SauceDemo is a demonstration website and does not process real payments.
- Checkout tests verify application behaviour, not real commercial transactions.
- The tests depend on the availability and current behaviour of SauceDemo.
- Website changes may require updates to selectors or expected results.
- Security, performance and load testing are outside the scope of this assignment.

## 9. Project Documentation

For more detailed information, refer to the README files in each project:

- [Robot Framework Project Documentation](robot-framework-project/README.md)
- [Playwright Project Documentation](Playwright-project-updated/README.md)

This repository is developed as part of the Fundamentals of Functional Testing course at Laurea University of Applied Sciences.

## 10. Use of AI Tools

ChatGPT (OpenAI) was used as a supplementary tool during the project for debugging assistance, troubleshooting, understanding technical issues, and improving documentation. All suggested changes were reviewed and evaluated by the project team.