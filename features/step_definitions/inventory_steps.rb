# frozen_string_literal: true

module InventoryWorld
  def inventory_page
    @inventory_page ||= InventoryPage.new
  end

  def cart_page
    @cart_page ||= CartPage.new
  end
end
World(InventoryWorld)

Then('I should see the {string} page with {int} products') do |title, count|
  expect(inventory_page.catalog_shown_with?(title, count)).to be true
end

Then('I should see the product list') do
  expect(inventory_page.product_list_displayed?).to be true
end

Then('every product should show a name, a price and an {string} button') do |label|
  expect(inventory_page.every_product_complete?(label)).to be true
end

Given('I have added {string} to my cart') do |product|
  inventory_page.click_product_button('Add to cart', product)
end

When('I add these products to my cart:') do |table|
  table.hashes.each do |row|
    inventory_page.click_product_button('Add to cart', row['product'])
  end
end

When('I click the {string} button of the {string}') do |label, product|
  inventory_page.click_product_button(label, product)
end

Then('the {string} button of the {string} should be visible') do |label, product|
  expect(inventory_page.product_button_displayed?(label, product)).to be true
end

Then('I should see the cart badge with the number {int}') do |count|
  expect(inventory_page.cart_badge_shows?(count)).to be true
end

Then('I should not see the cart badge') do
  expect(inventory_page.cart_badge_hidden?).to be true
end

# para Cart page

When('I click the shopping cart link') do
  inventory_page.open_cart
end

Then('I should be on the cart page') do
  expect(cart_page.displayed?).to be true
end

Then('I should see {string} in the cart list') do |product|
  expect(cart_page.lists_product?(product)).to be true
end

Then('I should not see {string} in the cart list') do |product|
  expect(cart_page.lacks_product?(product)).to be true
end

When('I click the "Continue Shopping" button on the cart page') do
  cart_page.continue_shopping
end