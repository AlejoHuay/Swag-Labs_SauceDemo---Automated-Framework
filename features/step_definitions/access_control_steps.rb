# frozen_string_literal: true

Given('I am not signed in') do
  @login_page = LoginPage.new

  @login_page.open
  expect(@login_page.displayed?).to be true
end

When('I attempt to access the product catalog directly') do
  InventoryPage.new.open_directly
end

Then('I should be asked to sign in') do
  login_page = @login_page || LoginPage.new
  expect(login_page.displayed?).to be true

  expect(login_page.error_message).to have_text(
    "Epic sadface: You can only access '/inventory.html' when you are logged in.",
    exact: true
  )
end

Then('I should not see any products') do
  expect(InventoryPage.new.product_list_hidden?).to be true
end
