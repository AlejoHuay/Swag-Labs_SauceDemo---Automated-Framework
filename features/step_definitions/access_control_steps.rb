# frozen_string_literal: true

Given('I am not signed in') do
  @login_page = LoginPage.new
  @inventory_page = InventoryPage.new

  @login_page.open
  expect(@login_page.displayed?).to be true
end

When('I attempt to access the product catalog directly') do
  @inventory_page.open_directly
end

Then('I should be asked to sign in') do
  expect(@login_page.displayed?).to be true

  expect(@login_page.error_message).to have_text(
    "Epic sadface: You can only access '/inventory.html' when you are logged in.",
    exact: true
  )
end

Then('the product catalog should not be displayed') do
  expect(InventoryPage.new.product_list_hidden?).to be true
end
