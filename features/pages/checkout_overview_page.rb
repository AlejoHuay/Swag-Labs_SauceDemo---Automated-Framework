# frozen_string_literal: true

require_relative 'base_page'

class CheckoutOverviewPage < BasePage
  PATH = '/checkout-step-two.html'
  TITLE = '[data-test="title"]'
  PRODUCT_NAME = '[data-test="inventory-item"] [data-test="inventory-item-name"]'
  ITEM_TOTAL = '[data-test="subtotal-label"]'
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
      has_css?(ITEM_TOTAL, exact_text: item_total)
  end

  def cancel_checkout
    find(:css, CANCEL_BUTTON).click
  end

  def confirm_purchase
    find(:css, FINISH_BUTTON).click
  end
end
