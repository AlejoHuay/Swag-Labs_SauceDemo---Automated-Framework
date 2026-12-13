# frozen_string_literal: true

require_relative 'base_page'

class LoginPage < BasePage
    USERNAME_FIELD = '[data-test="username"]'
    PASSWORD_FIELD = '[data-test="password"]'
    LOGIN_BUTTON = '[data-test="login-button"]'
    ERROR_MESSAGE = '[data-test="error"]'

    def open
        visit('/')
    end

    def sign_in(username:, password:)
        find(:css, USERNAME_FIELD).set(username)
        find(:css, PASSWORD_FIELD).set(password)
        find(:css, LOGIN_BUTTON).click
    end

    def error_message
        find(:css, ERROR_MESSAGE)
    end

    def validation_message_hidden?
      has_no_css?(ERROR_MESSAGE)
    end

    def displayed?
      has_current_path?('/') &&
        has_css?(USERNAME_FIELD) &&
        has_css?(PASSWORD_FIELD) &&
        has_css?(LOGIN_BUTTON) { |button| button.value == 'Login' }
    end
end
