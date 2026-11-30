import { expect, type Locator, type Page } from '@playwright/test';

export class SearchPage {
  readonly page: Page;
  readonly pageTitle: Locator;
  readonly sortDropdown: Locator;
  readonly productNames: Locator;

  constructor(page: Page) {
    this.page = page;

    this.pageTitle = page.locator('.title');

    this.sortDropdown =
      page.locator('.product_sort_container');

    this.productNames =
      page.locator('.inventory_item_name');
  }

  async expectInventoryPage() {
    await expect(this.pageTitle).toHaveText('Products');
  }

  async sortProducts(option: 'az' | 'za' | 'lohi' | 'hilo') {
    await this.sortDropdown.selectOption(option);
  }

  async getProductNames() {
    return this.productNames.allTextContents();
  }
}
