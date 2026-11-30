# frozen_string_literal: true

require_relative 'base_page'

class CartPage < BasePage
  PATH           = '/cart.html'
  CART_LIST      = '[data-test="cart-list"]'
  CART_ITEM_NAME = '[data-test="cart-list"] [data-test="inventory-item-name"]'

  def displayed?
    has_current_path?(PATH) && has_css?(CART_LIST)
  end

  def lists_product?(product_name)
    has_css?(CART_ITEM_NAME, text: product_name, exact_text: true)
  end

  def lacks_product?(product_name)
    has_no_css?(CART_ITEM_NAME, text: product_name, exact_text: true)
  end
end