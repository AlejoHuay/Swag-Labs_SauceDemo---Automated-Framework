# frozen_string_literal: true

When('I sign out') do
  @sidebar_menu_page = SidebarMenuPage.new
  @sidebar_menu_page.sign_out
end

Then('I should be on the login page') do
  expect(page).to have_current_path('/')
  expect(page).to have_css(LoginPage::USERNAME_FIELD)
  expect(page).to have_css(LoginPage::PASSWORD_FIELD)
  expect(page).to have_css(LoginPage::LOGIN_BUTTON)
end
