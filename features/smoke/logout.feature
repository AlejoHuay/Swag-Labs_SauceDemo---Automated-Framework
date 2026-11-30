Feature: User logout
  As an authenticated user
  I want to sign out of my account
  so that I can safely end my session

  @smoke @logout_success
  Scenario: Standard user signs out successfully
    Given I am logged in as a standard user
    When I sign out
    Then I should be on the login page

  @logout_protected_access
  Scenario: Signed-out user cannot access the product catalog
    Given I am logged in as a standard user
    And I sign out
    When I attempt to access the product catalog
    Then I should be on the login page
    And I should be informed that authentication is required
    And the product catalog should not be available
