# frozen_string_literal: true

module ProductDetailWorld
  def product_detail_page
    @product_detail_page ||= ProductDetailPage.new
  end
end
World(ProductDetailWorld)

When('I click the name of the product {string}') do |product_name|
  product_detail_page.open_from_catalog(product_name)
end

Then('I should see the product details page for {string}') do |product_name|
  expect(product_detail_page.displayed_for?(product_name)).to be true
end

Then('I should see the price {string}') do |price|
  expect(product_detail_page.price_shown?(price)).to be true
end
