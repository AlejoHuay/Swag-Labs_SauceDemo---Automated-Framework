Feature: User logout
  As an authenticated user
  I want to sign out of my account
  so that I can safely end my session

  Background:
    Given I am logged in as a standard user

  @smoke @logout_success
  Scenario: Standard user signs out successfully
    When I sign out
    Then I should see the login form with the username field, the password field and the "Login" button

  @regression @logout_protected_access
  Scenario: Signed-out user cannot access the product catalog
    Given I sign out
    When I attempt to access the product catalog directly
    Then I should be asked to sign in
    And the product catalog should not be available

  @regression @logout_cart_behavior
  Scenario: Shopping cart is preserved after signing out and signing in
    Given I add these products to my cart:
      | product               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
      | Sauce Labs Onesie     |
    And I should see the cart badge with the number 3
    When I sign out
    And I should see the login form with the username field, the password field and the "Login" button
    And I sign in with valid standard user credentials
    Then I should see the "Products" page with 6 products
    And I should see the cart badge with the number 3
    And the "Remove" button of the "Sauce Labs Backpack" should be visible
    And the "Remove" button of the "Sauce Labs Bike Light" should be visible
    And the "Remove" button of the "Sauce Labs Onesie" should be visible
    When I click the shopping cart link
    Then I should be on the cart page
    And the cart should list these products:
      | product               | quantity | price  |
      | Sauce Labs Backpack   | 1        | $29.99 |
      | Sauce Labs Bike Light | 1        | $9.99  |
      | Sauce Labs Onesie     | 1        | $7.99  |
