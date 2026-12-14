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
