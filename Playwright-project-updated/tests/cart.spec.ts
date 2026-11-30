import { test, expect } from '@playwright/test';
import { LoginPage } from '../pages/LoginPage';
import { CheckoutPage } from '../pages/CheckoutPage';
import { users, products } from '../test-data/testData';

// Login
test.describe('Shopping Cart', () => {
  test.beforeEach(async ({ page }) => {
    const loginPage = new LoginPage(page);

    await loginPage.goto();
    await loginPage.login(
      users.standard.username,
      users.standard.password,
    );

    await expect(page).toHaveURL(/inventory\.html/);
  });

  // TC-10: Add product to shopping cart
  test('positive: user can add a product to the shopping cart', async ({ page }) => {
    const checkout = new CheckoutPage(page);

    // Add Sauce Labs Backpack to cart
    await page.getByTestId('add-to-cart-sauce-labs-backpack').click();

    // Verify cart badge shows 1
    await expect(page.getByTestId('shopping-cart-badge')).toHaveText('1');

    // Open cart and verify product
    await checkout.openCart();

    await expect(
        page.locator('.cart_item').getByTestId('inventory-item-name')
    ).toHaveText(products.backpack);
  });
});