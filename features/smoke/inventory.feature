Feature: Product catalog and shopping cart
  As a shopper
  I want to add products from the catalog to my cart
  so that I can review them before checking out

  Background:
    Given I am logged in as a standard user

  @smoke @catalog
  Scenario: The catalog shows the product list
    Then I should see the "Products" page with 6 products
    And every product should show a name, a price and an "Add to cart" button

  @smoke @cart
  Scenario: Adding a product shows the cart badge
    When I click the "Add to cart" button of the "Sauce Labs Backpack"
    Then the "Remove" button of the "Sauce Labs Backpack" should be visible
    And I should see the cart badge with the number 1

  @smoke @cart
  Scenario: The cart page lists the added product
    Given I have added "Sauce Labs Backpack" to my cart
    When I click the shopping cart link
    Then I should be on the cart page
    And I should see "Sauce Labs Backpack" in the cart list

  @cart @regression
  Scenario: Removing a product hides the cart badge
    Given I have added "Sauce Labs Backpack" to my cart
    When I click the "Remove" button of the "Sauce Labs Backpack"
    Then the "Add to cart" button of the "Sauce Labs Backpack" should be visible
    And I should not see the cart badge

  @cart @regression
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

  @cart @regression
  Scenario: Adding several products updates the cart badge
    When I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
    Then I should see the cart badge with the number 2
    And the "Remove" button of the "Sauce Labs Backpack" should be visible
    And the "Remove" button of the "Sauce Labs Bike Light" should be visible

  @cart @regression
  Scenario: Removing a product from the cart page empties the cart
    Given I have "Sauce Labs Backpack" in my shopping cart
    When I click the "Remove" button of the "Sauce Labs Backpack"
    Then I should not see "Sauce Labs Backpack" in the cart list
    And I should not see the cart badge

  @cart @regression
  Scenario: Continue Shopping returns to the catalog keeping the cart
    Given I have "Sauce Labs Backpack" in my shopping cart
    When I click the "Continue Shopping" button on the cart page
    Then I should see the "Products" page with 6 products
    And I should see the cart badge with the number 1