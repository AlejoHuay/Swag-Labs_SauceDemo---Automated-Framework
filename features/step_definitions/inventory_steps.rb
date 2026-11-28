# frozen_string_literal: true

module InventoryWorld
  def inventory_page
    @inventory_page ||= InventoryPage.new
  end
end
World(InventoryWorld)

Then('I should see the product list') do
  expect(inventory_page.product_list_displayed?).to be true
end

Then('every product should show a name, a price and an {string} button') do |label|
  expect(inventory_page.every_product_complete?(label)).to be true
end