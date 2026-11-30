# frozen_string_literal: true

require_relative 'base_page'

class ProtectedAccessPage < BasePage
  INVENTORY_ITEM = '[data-test="inventory-item"]'

  def catalog_unavailable?
    has_no_css?(INVENTORY_ITEM)
  end
end
