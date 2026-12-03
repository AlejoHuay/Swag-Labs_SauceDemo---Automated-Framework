# frozen_string_literal: true

require_relative 'base_page'

class ProductDetailPage < BasePage
  PATH         = '/inventory-item.html'
  PRODUCT_LINK = 'a[data-test$="-title-link"]'
  DETAIL       = '[data-test="inventory-item"]'
  NAME         = '[data-test="inventory-item"] [data-test="inventory-item-name"]'
  PRICE        = '[data-test="inventory-item"] [data-test="inventory-item-price"]'

  def open_from_catalog(product_name)
    find(:css, PRODUCT_LINK, exact_text: product_name).click
  end

  def displayed_for?(product_name)
    has_current_path?(PATH, ignore_query: true) &&
      has_css?(NAME, exact_text: product_name)
  end

  def price_shown?(price)
    has_css?(PRICE, exact_text: price)
  end
end
