# frozen_string_literal: true

require_relative 'base_page'

class SidebarMenuPage < BasePage
  MENU_BUTTON = '#react-burger-menu-btn'
  LOGOUT_LINK = '[data-test="logout-sidebar-link"]'

  def sign_out
    find(:css, MENU_BUTTON).click
    find(:css, LOGOUT_LINK).click
  end
end
