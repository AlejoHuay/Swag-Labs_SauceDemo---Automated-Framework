# frozen_string_literal: true

require_relative 'base_page'

class CartPage < BasePage
  PATH           = '/cart.html'
  CART_LIST      = '[data-test="cart-list"]'
  CONTINUE_SHOPPING = '[data-test="continue-shopping"]'
  CHECKOUT_BUTTON = '[data-test="checkout"]'

  def displayed?
    has_current_path?(PATH) && has_css?(CART_LIST)
  end

  def lists_product?(product_name)
    has_xpath?(item_name_xpath(product_name))
  end

  def lists_product_with?(product_name, quantity, price)
    has_xpath?(
      "#{item_row_xpath(product_name)}" \
      "[.//*[@data-test='item-quantity'][normalize-space(.)='#{quantity}']]" \
      "[.//*[@data-test='inventory-item-price'][normalize-space(.)='#{price}']]"
    )
  end

  def lacks_product?(product_name)
    displayed? && has_no_xpath?(item_name_xpath(product_name))
  end

  def continue_shopping
    find(:css, CONTINUE_SHOPPING).click
  end

  def proceed_to_checkout
    find(:css, CHECKOUT_BUTTON).click
  end

  private

  def item_row_xpath(product_name)
    ".//*[@data-test='cart-list']//*[@data-test='inventory-item']" \
      "[.//*[@data-test='inventory-item-name'][normalize-space(.)='#{product_name}']]"
  end

  def item_name_xpath(product_name)
    ".//*[@data-test='cart-list']//*[@data-test='inventory-item-name'][normalize-space(.)='#{product_name}']"
  end
end