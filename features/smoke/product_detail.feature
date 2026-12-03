Feature: Product details
  As a shopper
  I want to open a product from the catalog
  so that I can see its details before buying

  Background:
    Given I am logged in as a standard user

  @catalog @regression
  Scenario: Opening a product shows its details
    When I click the name of the product "Sauce Labs Backpack"
    Then I should see the product details page for "Sauce Labs Backpack"
    And I should see the price "$29.99"
