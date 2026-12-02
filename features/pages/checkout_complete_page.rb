# frozen_string_literal: true

require_relative 'base_page'

class CheckoutCompletePage < BasePage
  PATH = '/checkout-complete.html'
  TITLE = '[data-test="title"]'
  COMPLETE_HEADER = '[data-test="complete-header"]'
  BACK_HOME_BUTTON = '[data-test="back-to-products"]'

  def return_to_catalog
    find(:css, BACK_HOME_BUTTON).click
  end

  def confirmation_displayed?(message)
    has_current_path?(PATH) &&
      has_css?(TITLE, exact_text: 'Checkout: Complete!') &&
      has_css?(COMPLETE_HEADER, exact_text: message)
  end
end
