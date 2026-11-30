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

  @cart
  Scenario: Removing a product hides the cart badge
    When I click the "Add to cart" button of the "Sauce Labs Backpack"
    And I click the "Remove" button of the "Sauce Labs Backpack"
    Then the "Add to cart" button of the "Sauce Labs Backpack" should be visible
    And I should not see the cart badge

  @cart
  Scenario Outline: Each product can be added to the cart
    When I click the "Add to cart" button of the "<product>"
    Then the "Remove" button of the "<product>" should be visible
    And I should see the cart badge with the number 1

    Examples:
      | product                           |
      | Sauce Labs Backpack               |
      | Sauce Labs Bike Light             |
      | Sauce Labs Bolt T-Shirt           |
      | Sauce Labs Fleece Jacket          |
      | Sauce Labs Onesie                 |
      | Test.allTheThings() T-Shirt (Red) |

  @cart
  Scenario: Removing a product from the cart page empties the cart
    When I click the "Add to cart" button of the "Sauce Labs Backpack"
    And I click the shopping cart link
    And I click the "Remove" button of the "Sauce Labs Backpack"
    Then I should not see "Sauce Labs Backpack" in the cart list
    And I should not see the cart badge 

  @cart
  Scenario: Continue Shopping returns to the catalog keeping the cart
    When I click the "Add to cart" button of the "Sauce Labs Backpack"
    And I click the shopping cart link
    And I click the "Continue Shopping" button on the cart page
    Then I should see the product catalog
    And I should see the cart badge with the number 1