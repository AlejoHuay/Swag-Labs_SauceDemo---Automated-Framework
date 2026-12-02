# frozen_string_literal: true

require_relative 'base_page'

class CheckoutInformationPage < BasePage
  PATH = '/checkout-step-one.html'
  FIRST_NAME_FIELD = '[data-test="firstName"]'
  LAST_NAME_FIELD = '[data-test="lastName"]'
  POSTAL_CODE_FIELD = '[data-test="postalCode"]'
  CONTINUE_BUTTON = '[data-test="continue"]'
  CANCEL_BUTTON = '[data-test="cancel"]'
  ERROR_MESSAGE = '[data-test="error"]'

  def displayed?
    has_current_path?(PATH) &&
      has_css?(FIRST_NAME_FIELD) &&
      has_css?(LAST_NAME_FIELD) &&
      has_css?(POSTAL_CODE_FIELD)
  end

  def provide_information(first_name:, last_name:, postal_code:)
    find(:css, FIRST_NAME_FIELD).set(first_name)
    find(:css, LAST_NAME_FIELD).set(last_name)
    find(:css, POSTAL_CODE_FIELD).set(postal_code)
  end

  def continue_to_overview
    find(:css, CONTINUE_BUTTON).click
  end

  def cancel_checkout
    find(:css, CANCEL_BUTTON).click
  end

  def error_message_displayed?(expected_message)
    has_css?(ERROR_MESSAGE, exact_text: expected_message)
  end
end
