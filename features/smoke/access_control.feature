Feature: Access to protected pages
  As a visitor who is not signed in
  I want to be blocked from protected pages
  so that only authenticated users can see the catalog

  @smoke @unauthenticated_access
  Scenario: Unauthenticated visitor cannot access the product catalog
    Given I am not signed in
    When I attempt to access the product catalog directly
    Then I should be asked to sign in
    And I should not see any products
