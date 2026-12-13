Feature: Catalog sorting
  As a shopper
  I want to sort the product catalog
  so that I can find products by name or by price

  Background:
    Given I am logged in as a standard user

  @catalog @regression
  Scenario: Products can be sorted by name from A to Z
    When I sort the products by "Name (A to Z)"
    Then the products should be listed in this order:
      | product                           |
      | Sauce Labs Backpack               |
      | Sauce Labs Bike Light             |
      | Sauce Labs Bolt T-Shirt           |
      | Sauce Labs Fleece Jacket          |
      | Sauce Labs Onesie                 |
      | Test.allTheThings() T-Shirt (Red) |

  @catalog @regression
  Scenario: Products can be sorted by name from Z to A
    When I sort the products by "Name (Z to A)"
    Then the products should be listed in this order:
      | product                           |
      | Test.allTheThings() T-Shirt (Red) |
      | Sauce Labs Onesie                 |
      | Sauce Labs Fleece Jacket          |
      | Sauce Labs Bolt T-Shirt           |
      | Sauce Labs Bike Light             |
      | Sauce Labs Backpack               |

  @catalog @regression
  Scenario Outline: Products can be sorted by price
    When I sort the products by "<option>"
    Then the product prices should be in <direction> order

    Examples:
      | option              | direction  |
      | Price (low to high) | ascending  |
      | Price (high to low) | descending |
