# frozen_string_literal: true

When('I sign out') do
  @sidebar_menu_page = SidebarMenuPage.new
  @sidebar_menu_page.sign_out
end

Then('the product catalog should not be available') do
  expect(ProtectedAccessPage.new.catalog_unavailable?).to be true
end
