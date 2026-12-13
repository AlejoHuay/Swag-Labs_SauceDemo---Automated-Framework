Feature: Product details
  As a shopper
  I want to open a product from the catalog
  so that I can see its details before buying

  Background:
    Given I am logged in as a standard user

  @catalog @regression
  Scenario Outline: Opening a product shows its details
    When I click the name of the product "<product>"
    Then I should see the product details page for "<product>"
    And I should see the price "<price>"

    Examples:
      | product                           | price  |
      | Sauce Labs Backpack               | $29.99 |
      | Sauce Labs Bike Light             | $9.99  |
      | Sauce Labs Bolt T-Shirt           | $15.99 |
      | Sauce Labs Fleece Jacket          | $49.99 |
      | Sauce Labs Onesie                 | $7.99  |
      | Test.allTheThings() T-Shirt (Red) | $15.99 |
