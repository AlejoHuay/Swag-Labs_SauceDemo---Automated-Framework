# frozen_string_literal: true

require_relative 'base_page'

class ProtectedAccessPage < BasePage
  INVENTORY_PATH = '/inventory.html'
  INVENTORY_ITEM = '[data-test="inventory-item"]'

  def attempt_to_access_catalog
    visit(INVENTORY_PATH)
  end

  def catalog_unavailable?
    has_no_css?(INVENTORY_ITEM)
  end
end
