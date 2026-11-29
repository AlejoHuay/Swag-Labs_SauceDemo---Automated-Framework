Feature: Product catalog and shopping cart
  As a shopper
  I want to add products from the catalog to my cart
  so that I can review them before checking out

  Background:
    Given I am logged in as a standard user

  @smoke @catalog
  Scenario: The catalog shows the product list
    Then I should see the product list
    And every product should show a name, a price and an "Add to cart" button

  @smoke @cart
  Scenario: Adding a product shows the cart badge
    When I click the "Add to cart" button of the "Sauce Labs Backpack"
    Then the "Remove" button of the "Sauce Labs Backpack" should be visible
    And I should see the cart badge with the number 1  

  @smoke @cart
  Scenario: The cart page lists the added product
    When I click the "Add to cart" button of the "Sauce Labs Backpack"
    And I click the shopping cart link
    Then I should be on the cart page
    And I should see "Sauce Labs Backpack" in the cart list  