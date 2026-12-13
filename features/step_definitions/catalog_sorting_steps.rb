# frozen_string_literal: true

When('I sort the products by {string}') do |option|
  inventory_page.sort_by(option)
end

Then('the products should be listed in this order:') do |table|
  expected = table.hashes.map { |row| row.fetch('product') }

  expect(inventory_page.product_names).to eq(expected)
end

Then('the product prices should be in {word} order') do |direction|
  prices = inventory_page.product_prices
  expected = prices.sort
  expected.reverse! if direction == 'descending'

  raise ArgumentError, "Unsupported order: #{direction}" unless %w[ascending descending].include?(direction)

  expect(prices).to eq(expected)
end
