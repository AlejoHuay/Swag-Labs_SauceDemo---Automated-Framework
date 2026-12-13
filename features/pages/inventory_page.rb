# frozen_string_literal: true

require_relative 'base_page'

class InventoryPage < BasePage
  PRODUCT_LIST  = '[data-test="inventory-list"]'
  PRODUCT       = '[data-test="inventory-list"] [data-test="inventory-item"]'
  PRODUCT_NAME  = '[data-test="inventory-item-name"]'
  PRODUCT_PRICE = '[data-test="inventory-item-price"]'
  CART_BADGE    = '[data-test="shopping-cart-badge"]'
  CART_LINK     = '[data-test="shopping-cart-link"]'
  SORT_SELECT   = '[data-test="product-sort-container"]'
  PATH          = '/inventory.html'
  TITLE         = '[data-test="title"]'

  def product_list_displayed?
    has_css?(PRODUCT_LIST) && has_css?(PRODUCT, minimum: 1)
  end

  def catalog_shown_with?(title, count)
    has_current_path?(PATH) &&
      has_css?(TITLE, exact_text: title) &&
      has_css?(PRODUCT, count: count)
  end

  def every_product_complete?(button_label)
    return false unless has_css?(PRODUCT, minimum: 1)

    all(PRODUCT).all? do |product|
      product.has_css?(PRODUCT_NAME) &&
        product.has_css?(PRODUCT_PRICE) &&
        product.has_css?('button', exact_text: button_label)
    end
  end

  def click_product_button(label, product_name)
    find(:css, product_button(label, product_name)).click
  end

  def product_button_displayed?(label, product_name)
    has_css?(product_button(label, product_name))
  end

  def cart_badge_shows?(count)
    has_css?(CART_BADGE, text: count.to_s, exact_text: true)
  end

  def cart_badge_hidden?
    has_no_css?(CART_BADGE)
  end

  def open_cart
    find(:css, CART_LINK).click
  end

  def open_directly
    visit('/inventory.html')
  end

  def product_list_hidden?
    has_no_css?(PRODUCT_LIST)
  end

  def sort_by(option)
    find(:css, SORT_SELECT).select(option)
  end

  def product_names
    has_css?(PRODUCT, minimum: 1)
    all(:css, "#{PRODUCT} #{PRODUCT_NAME}").map { |name| name.text.strip }
  end

  def product_prices
    has_css?(PRODUCT, minimum: 1)
    all(:css, "#{PRODUCT} #{PRODUCT_PRICE}").map { |price| price.text.delete('$').to_f }
  end

  private

  def product_button(label, product_name)
    test_id = "#{label}-#{product_name}".gsub(/\s+/, '-').downcase
    "[data-test=\"#{test_id}\"]"
  end
end