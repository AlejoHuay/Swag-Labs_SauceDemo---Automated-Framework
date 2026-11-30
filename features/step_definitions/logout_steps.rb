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

When('I attempt to access the product catalog') do
  @protected_access_page = ProtectedAccessPage.new
  @protected_access_page.attempt_to_access_catalog
end

Then('I should be informed that authentication is required') do
  expect(@login_page.error_message).to have_text(
    "Epic sadface: You can only access '/inventory.html' when you are logged in.",
    exact: true
  )
end

Then('the product catalog should not be available') do
  expect(@protected_access_page.catalog_unavailable?).to be true
end
