Feature: Catalog sorting
  As a shopper
  I want to sort the product catalog
  so that I can find products by name or by price

  Background:
    Given I am logged in as a standard user

  @catalog @regression
  Scenario Outline: Products can be sorted
    When I sort the products by "<option>"
    Then the first product should be "<first_product>"

    Examples:
      | option              | first_product                     |
      | Name (A to Z)       | Sauce Labs Backpack               |
      | Name (Z to A)       | Test.allTheThings() T-Shirt (Red) |
      | Price (low to high) | Sauce Labs Onesie                 |
      | Price (high to low) | Sauce Labs Fleece Jacket          |
