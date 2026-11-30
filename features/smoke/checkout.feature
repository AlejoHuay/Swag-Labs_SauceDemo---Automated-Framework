Feature: Checkout
  As a shopper
  I want to complete my purchase
  so that I can receive the products I ordered

  @smoke @checkout_success
  Scenario: Shopper completes a purchase successfully
    Given I am logged in as a standard user
    And I have "Sauce Labs Backpack" in my shopping cart
    When I proceed to checkout
    And I provide valid checkout information
    Then I should be able to review my order
    And my order should include "Sauce Labs Backpack"
    When I confirm my purchase
    Then my purchase should be completed successfully

  @checkout_required_information
  Scenario Outline: Shopper cannot proceed with incomplete checkout information
    Given I am logged in as a standard user
    And I have "Sauce Labs Backpack" in my shopping cart
    When I proceed to checkout
    And I provide checkout information with "<first_name>", "<last_name>" and "<postal_code>"
    Then I should remain on the checkout information page
    And I should see the checkout error "<error_message>"

    Examples:
      | first_name | last_name | postal_code | error_message                  |
      |            | Perez     | 12345       | Error: First Name is required  |
      | Juan       |           | 12345       | Error: Last Name is required   |
      | Juan       | Perez     |             | Error: Postal Code is required |
