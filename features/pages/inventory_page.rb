# frozen_string_literal: true

require_relative 'base_page'

class InventoryPage < BasePage
  PRODUCT_LIST  = '[data-test="inventory-list"]'
  PRODUCT       = '[data-test="inventory-list"] [data-test="inventory-item"]'
  PRODUCT_NAME  = '[data-test="inventory-item-name"]'
  PRODUCT_PRICE = '[data-test="inventory-item-price"]'

  def product_list_displayed?
    has_css?(PRODUCT_LIST) && has_css?(PRODUCT, minimum: 1)
  end

  def every_product_complete?(button_label)
    return false unless has_css?(PRODUCT, minimum: 1)

    all(PRODUCT).all? do |product|
      product.has_css?(PRODUCT_NAME) &&
        product.has_css?(PRODUCT_PRICE) &&
        product.has_css?('button', exact_text: button_label)
    end
  end
end