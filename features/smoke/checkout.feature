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
