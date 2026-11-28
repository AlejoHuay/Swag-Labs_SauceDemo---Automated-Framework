Feature: User authentication

    @smoke @login_success
    Scenario: Standard user signs in successfully
        Given I am on the login page
        When I sign in with valid standard user credentials
        Then I should see the product catalog

    @smoke @login_locked_out
    Scenario: Locked-out user cannot sign in
        Given I am on the login page
        When I sign in with valid credentials for a locked-out user
        Then I should be informed that my account is locked
        And I should remain on the login page

    @smoke @login_invalid_credentials
    Scenario: Standard user cannot sign in with an incorrect password
    Given I am on the login page
    When I sign in as a standard user with an incorrect password
    Then I should be informed that my credentials are invalid
    And I should remain on the login page
