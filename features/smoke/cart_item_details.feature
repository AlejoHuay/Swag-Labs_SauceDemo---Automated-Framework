Feature: Cart item details
  As a shopper
  I want to see the quantity and price of each product in my cart
  so that I can check my order before checking out

  Background:
    Given I am logged in as a standard user

  @cart @regression
  Scenario: The cart shows the quantity and price of each product
    Given I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
    When I click the shopping cart link
    Then the cart should list these products:
      | product               | quantity | price  |
      | Sauce Labs Backpack   | 1        | $29.99 |
      | Sauce Labs Bike Light | 1        | $9.99  |
