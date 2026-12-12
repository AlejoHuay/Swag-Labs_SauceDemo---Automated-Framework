# frozen_string_literal: true

module CheckoutWorld
  def submit_checkout_information(first_name:, last_name:, postal_code:)
    @checkout_information_page = CheckoutInformationPage.new

    expect(@checkout_information_page.displayed?).to be true

    @checkout_information_page.provide_information(
      first_name: first_name,
      last_name: last_name,
      postal_code: postal_code
    )

    @checkout_information_page.continue_to_overview
  end
end

World(CheckoutWorld)

When('I provide valid checkout information') do
  submit_checkout_information(
    first_name: 'Juan',
    last_name: 'Perez',
    postal_code: '12345'
  )
end

Then('I should see the order summary') do
  @checkout_overview_page = CheckoutOverviewPage.new

  expect(@checkout_overview_page.displayed?).to be true
end

Then('I should see the order summary with {string} and the item total {string}') do |product_name, item_total|
  expect(CheckoutOverviewPage.new.summary_shows?(product_name, item_total)).to be true
end

Then('the order summary should include {string}') do |product_name|
  checkout_overview_page = CheckoutOverviewPage.new
  expect(checkout_overview_page.includes_product?(product_name)).to be true
end

When('I confirm my purchase') do
  @checkout_overview_page = CheckoutOverviewPage.new
  @checkout_overview_page.confirm_purchase
end

Then('I should see the order confirmation message {string}') do |message|
  @checkout_complete_page = CheckoutCompletePage.new

  expect(@checkout_complete_page.confirmation_displayed?(message)).to be true
end

Given('I have {string} in my shopping cart') do |product_name|
  inventory_page.click_product_button('Add to cart', product_name)
  inventory_page.open_cart

  expect(cart_page.displayed?).to be true
  expect(cart_page.lists_product?(product_name)).to be true
end

When('I proceed to checkout') do
  cart_page.proceed_to_checkout
end

When('I provide checkout information with {string}, {string} and {string}') do |first_name, last_name, postal_code|
  submit_checkout_information(
    first_name: first_name,
    last_name: last_name,
    postal_code: postal_code
  )
end

Then('I should remain on the checkout information page') do
  expect(@checkout_information_page.displayed?).to be true
end

Then('I should see the checkout error {string}') do |error_message|
  expect(@checkout_information_page.error_message_displayed?(error_message)).to be true
end

When('I cancel checkout information') do
  checkout_information_page = CheckoutInformationPage.new
  checkout_information_page.cancel_checkout
end

When('I cancel the order summary') do
  checkout_overview_page = CheckoutOverviewPage.new
  checkout_overview_page.cancel_checkout
end

Then('the order summary should include these products:') do |table|
  checkout_overview_page = CheckoutOverviewPage.new

  table.hashes.each do |row|
    product_name = row.fetch('product')

    expect(checkout_overview_page.includes_product?(product_name)).to be true
  end
end

When('I return to the catalog after purchase') do
  checkout_complete_page = CheckoutCompletePage.new
  checkout_complete_page.return_to_catalog
end
