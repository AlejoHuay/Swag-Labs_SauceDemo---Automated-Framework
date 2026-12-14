Feature: Checkout
  As a shopper
  I want to complete my purchase
  so that I can receive the products I ordered

  Background:
    Given I am logged in as a standard user

  @smoke @checkout_success
  Scenario: Shopper completes a purchase successfully
    Given I have "Sauce Labs Backpack" in my shopping cart
    When I proceed to checkout
    And I provide valid checkout information
    And I confirm my purchase
    Then I should see the order confirmation message "Thank you for your order!"

  @regression @checkout_review
  Scenario: Shopper reviews the selected product before confirming the purchase
    Given I have "Sauce Labs Backpack" in my shopping cart
    When I proceed to checkout
    And I provide valid checkout information
    Then I should see the order summary with "Sauce Labs Backpack" and the item total "Item total: $29.99"

  @regression @checkout_tax
  Scenario Outline: Shopper reviews the calculated tax before confirming the purchase
    Given I have "<product>" in my shopping cart
    When I proceed to checkout
    And I provide valid checkout information
    Then I should see the order summary with "<product>" and the item total "<subtotal>"
    And the order tax should be "<tax>"

    Examples:
      | product                  | subtotal           | tax        |
      | Sauce Labs Onesie        | Item total: $7.99  | Tax: $0.64 |
      | Sauce Labs Backpack      | Item total: $29.99 | Tax: $2.40 |
      | Sauce Labs Fleece Jacket | Item total: $49.99 | Tax: $4.00 |

  @regression @checkout_required_information
  Scenario Outline: Shopper cannot proceed with incomplete checkout information
    Given I have "Sauce Labs Backpack" in my shopping cart
    When I proceed to checkout
    And I provide checkout information with "<first_name>", "<last_name>" and "<postal_code>"
    Then I should remain on the checkout information page
    And I should see the checkout error "<error_message>"

    Examples:
      | first_name | last_name | postal_code | error_message                  |
      |            | Perez     | 12345       | Error: First Name is required  |
      | Juan       |           | 12345       | Error: Last Name is required   |
      | Juan       | Perez     |             | Error: Postal Code is required |

  @regression @checkout_information_cancel
  Scenario: Cancelling checkout information preserves the shopping cart
    Given I have "Sauce Labs Backpack" in my shopping cart
    And I proceed to checkout
    When I cancel checkout information
    Then I should be on the cart page
    And I should see "Sauce Labs Backpack" in the cart list

  @regression @checkout_overview_cancel
  Scenario: Cancelling the order summary preserves the shopping cart
    Given I have "Sauce Labs Backpack" in my shopping cart
    And I proceed to checkout
    And I provide valid checkout information
    When I cancel the order summary
    Then I should see the "Products" page with 6 products
    And the "Remove" button of the "Sauce Labs Backpack" should be visible
    And I should see the cart badge with the number 1

  @regression @checkout_multiple_cancel @checkout_multiple_information_cancel
  Scenario: Cancelling checkout information preserves multiple products
    Given I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
      | Sauce Labs Onesie     |
    And I click the shopping cart link
    And I proceed to checkout
    When I cancel checkout information
    Then I should be on the cart page
    And the cart should list these products:
      | product               | quantity | price  |
      | Sauce Labs Backpack   | 1        | $29.99 |
      | Sauce Labs Bike Light | 1        | $9.99  |
      | Sauce Labs Onesie     | 1        | $7.99  |
    And I should see the cart badge with the number 3

  @regression @checkout_multiple_cancel @checkout_multiple_overview_cancel
  Scenario: Cancelling the order summary preserves multiple products
    Given I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
      | Sauce Labs Onesie     |
    And I click the shopping cart link
    And I proceed to checkout
    And I provide valid checkout information
    When I cancel the order summary
    Then I should see the "Products" page with 6 products
    And the "Remove" button of the "Sauce Labs Backpack" should be visible
    And the "Remove" button of the "Sauce Labs Bike Light" should be visible
    And the "Remove" button of the "Sauce Labs Onesie" should be visible
    And I should see the cart badge with the number 3

  @regression @checkout_multiple_products
  Scenario: Shopper reviews multiple products before confirming the purchase
    Given I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
      | Sauce Labs Onesie     |
    And I click the shopping cart link
    When I proceed to checkout
    And I provide valid checkout information
    Then the order summary should list these products:
      | product               | quantity | price  |
      | Sauce Labs Backpack   | 1        | $29.99 |
      | Sauce Labs Bike Light | 1        | $9.99  |
      | Sauce Labs Onesie     | 1        | $7.99  |
    And the order subtotal should be "Item total: $47.97"

  @regression @checkout_total @checkout_total_two_products
  Scenario: Shopper verifies the final order total for two products
    Given I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
    And I click the shopping cart link
    When I proceed to checkout
    And I provide valid checkout information
    Then the order summary should list these products:
      | product               | quantity | price  |
      | Sauce Labs Backpack   | 1        | $29.99 |
      | Sauce Labs Bike Light | 1        | $9.99  |
    And the order subtotal should be "Item total: $39.98"
    And the order tax should be "Tax: $3.20"
    And the order total should be "Total: $43.18"

  @regression @checkout_total @checkout_total_three_products
  Scenario: Shopper verifies the final order total for three products
    Given I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
      | Sauce Labs Onesie     |
    And I click the shopping cart link
    When I proceed to checkout
    And I provide valid checkout information
    Then the order summary should list these products:
      | product               | quantity | price  |
      | Sauce Labs Backpack   | 1        | $29.99 |
      | Sauce Labs Bike Light | 1        | $9.99  |
      | Sauce Labs Onesie     | 1        | $7.99  |
    And the order subtotal should be "Item total: $47.97"
    And the order tax should be "Tax: $3.84"
    And the order total should be "Total: $51.81"

  @regression @checkout_multiple_purchase
  Scenario: Shopper completes a purchase with multiple products
    Given I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
      | Sauce Labs Onesie     |
    And I click the shopping cart link
    And I proceed to checkout
    And I provide valid checkout information
    When I confirm my purchase
    Then I should see the order confirmation message "Thank you for your order!"
    When I return to the catalog after purchase
    Then I should see the "Products" page with 6 products
    And I should not see the cart badge
    And the "Add to cart" button of the "Sauce Labs Backpack" should be visible
    And the "Add to cart" button of the "Sauce Labs Bike Light" should be visible
    And the "Add to cart" button of the "Sauce Labs Onesie" should be visible

  @regression @checkout_back_home
  Scenario: Shopper returns to the catalog after completing a purchase
    Given I have "Sauce Labs Backpack" in my shopping cart
    And I proceed to checkout
    And I provide valid checkout information
    And I confirm my purchase
    When I return to the catalog after purchase
    Then I should see the "Products" page with 6 products
    And I should not see the cart badge
    And the "Add to cart" button of the "Sauce Labs Backpack" should be visible
