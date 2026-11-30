Feature: Access to protected pages

  @smoke @unauthenticated_access
  Scenario: Unauthenticated visitor cannot access the product catalog
    Given I am not signed in
    When I attempt to access the product catalog directly
    Then I should be asked to sign in
    And the product catalog should not be displayed