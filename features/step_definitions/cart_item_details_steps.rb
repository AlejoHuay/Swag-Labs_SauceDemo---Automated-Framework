# frozen_string_literal: true

Then('the cart should list these products:') do |table|
  expect(cart_page.displayed?).to be true

  table.hashes.each do |row|
    expect(
      cart_page.lists_product_with?(row.fetch('product'), row.fetch('quantity'), row.fetch('price'))
    ).to be true
  end
end
