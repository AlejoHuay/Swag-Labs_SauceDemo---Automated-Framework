# frozen_string_literal: true

When('I provide valid checkout information') do
  @checkout_information_page = CheckoutInformationPage.new

  expect(@checkout_information_page.displayed?).to be true

  @checkout_information_page.provide_information(
    first_name: 'Juan',
    last_name: 'Perez',
    postal_code: '12345'
  )

  @checkout_information_page.continue_to_overview
end

Then('I should be able to review my order') do
  @checkout_overview_page = CheckoutOverviewPage.new

  expect(@checkout_overview_page.displayed?).to be true
end

Then('my order should include {string}') do |product_name|
  expect(@checkout_overview_page.includes_product?(product_name)).to be true
end

When('I confirm my purchase') do
  @checkout_overview_page.confirm_purchase
end

Then('my purchase should be completed successfully') do
  @checkout_complete_page = CheckoutCompletePage.new

  expect(@checkout_complete_page.purchase_completed?).to be true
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
