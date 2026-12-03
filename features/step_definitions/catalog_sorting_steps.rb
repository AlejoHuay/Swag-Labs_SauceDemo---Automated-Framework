# frozen_string_literal: true

When('I sort the products by {string}') do |option|
  inventory_page.sort_by(option)
end

Then('the first product should be {string}') do |product_name|
  expect(inventory_page.first_product_is?(product_name)).to be true
end
