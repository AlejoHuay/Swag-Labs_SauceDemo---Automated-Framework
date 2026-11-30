Feature: User logout
  As an authenticated user
  I want to sign out of my account
  so that I can safely end my session

  @smoke @logout_success
  Scenario: Standard user signs out successfully
    Given I am logged in as a standard user
    When I sign out
    Then I should be on the login page
