# frozen_string_literal: true

require_relative 'base_page'

class CheckoutOverviewPage < BasePage
  PATH = '/checkout-step-two.html'
  TITLE = '[data-test="title"]'
  PRODUCT_NAME = '[data-test="inventory-item"] [data-test="inventory-item-name"]'
  FINISH_BUTTON = '[data-test="finish"]'

  def displayed?
    has_current_path?(PATH) &&
      has_css?(TITLE, exact_text: 'Checkout: Overview')
  end

  def includes_product?(product_name)
    has_css?(PRODUCT_NAME, exact_text: product_name)
  end

  def confirm_purchase
    find(:css, FINISH_BUTTON).click
  end
end
