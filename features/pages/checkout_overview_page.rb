# frozen_string_literal: true

require_relative 'base_page'

class CheckoutOverviewPage < BasePage
  PATH = '/checkout-step-two.html'
  TITLE = '[data-test="title"]'
  PRODUCT = '[data-test="inventory-item"]'
  PRODUCT_NAME = '[data-test="inventory-item"] [data-test="inventory-item-name"]'
  PRODUCT_QUANTITY = '[data-test="item-quantity"]'
  PRODUCT_PRICE = '[data-test="inventory-item-price"]'
  ITEM_TOTAL = '[data-test="subtotal-label"]'
  TAX = '[data-test="tax-label"]'
  TOTAL = '[data-test="total-label"]'
  FINISH_BUTTON = '[data-test="finish"]'
  CANCEL_BUTTON = '[data-test="cancel"]'

  def displayed?
    has_current_path?(PATH) &&
      has_css?(TITLE, exact_text: 'Checkout: Overview')
  end

  def includes_product?(product_name)
    has_css?(PRODUCT_NAME, exact_text: product_name)
  end

  def summary_shows?(product_name, item_total)
    displayed? &&
      includes_product?(product_name) &&
      subtotal_shows?(item_total)
  end

  def product_count_matches?(count)
    has_css?(PRODUCT, count: count)
  end

  def lists_product_with?(product_name, quantity, price)
    has_css?(PRODUCT) do |product|
      product.has_css?('[data-test="inventory-item-name"]', exact_text: product_name) &&
        product.has_css?(PRODUCT_QUANTITY, exact_text: quantity) &&
        product.has_css?(PRODUCT_PRICE, exact_text: price)
    end
  end

  def subtotal_shows?(item_total)
    has_css?(ITEM_TOTAL, exact_text: item_total)
  end

  def tax_shows?(tax)
    has_css?(TAX, exact_text: tax)
  end

  def total_shows?(total)
    has_css?(TOTAL, exact_text: total)
  end

  def cancel_checkout
    find(:css, CANCEL_BUTTON).click
  end

  def confirm_purchase
    find(:css, FINISH_BUTTON).click
  end
end
