Feature: User authentication

    @smoke @login_success
    Scenario: Standard user signs in successfully
        Given I am on the login page
        When I sign in with valid standard user credentials
        Then I should see the product catalog

    @smoke @login_locked_out
    Scenario: Locked-out user cannot sign in
        Given I am on the login page
        When I attempt to sign in with valid credentials for a locked-out user
        Then I should see the login validation message "Epic sadface: Sorry, this user has been locked out."
        And I should remain on the login page

    @smoke @login_invalid_credentials
    Scenario: Standard user cannot sign in with an incorrect password
        Given I am on the login page
        When I attempt to sign in as a standard user with an incorrect password
        Then I should see the login validation message "Epic sadface: Username and password do not match any user in this service"
        And I should remain on the login page

    @regression @login_unknown_user
    Scenario: An unknown user cannot sign in
        Given I am on the login page
        When I attempt to sign in with an unknown username
        Then I should see the login validation message "Epic sadface: Username and password do not match any user in this service"
        And I should remain on the login page
        And the product catalog should not be displayed

    @regression @login_retry_success
    Scenario: Standard user signs in after correcting an incorrect password
        Given I am on the login page
        And my previous sign-in attempt was rejected because of an incorrect password
        When I sign in with valid standard user credentials
        Then I should see the product catalog
        And I should not see a login validation message

    @regression @login_required_fields
    Scenario Outline: Sign-in requires a <missing_field>
        Given I am on the login page
        When I attempt to sign in without a "<missing_field>"
        Then I should see the login validation message "<message>"
        And I should remain on the login page

        Examples:
        | missing_field | message                           |
        | username      | Epic sadface: Username is required |
        | password      | Epic sadface: Password is required |
