# frozen_string_literal: true

Given('I am on the login page') do
  @login_page = LoginPage.new
  @login_page.open
end

When('I sign in with valid standard user credentials') do
  @login_page.sign_in(
    username: ENV.fetch('TEST_USERNAME'),
    password: ENV.fetch('TEST_PASSWORD')
  )
end

Then('I should see the product catalog') do
  expect(page).to have_current_path('/inventory.html')
  expect(page).to have_content('Products')
  expect(InventoryPage.new.product_list_displayed?).to be true
end

When('I attempt to sign in with valid credentials for a locked-out user') do
  @login_page.sign_in(
    username: ENV.fetch('LOCKED_OUT_USERNAME'),
    password: ENV.fetch('TEST_PASSWORD')
  )
end

Then('I should see the login form with the username field, the password field and the "Login" button') do
  login_page = @login_page || LoginPage.new
  expect(login_page.displayed?).to be true
end

Then('I should remain on the login page') do
  expect(@login_page.displayed?).to be true
end

When('I attempt to sign in as a standard user with an incorrect password') do
  @login_page.sign_in(
    username: ENV.fetch('TEST_USERNAME'),
    password: ENV.fetch('INVALID_PASSWORD')
  )
end

When('I attempt to sign in with an unknown username') do
  @login_page.sign_in(
    username: ENV.fetch('UNKNOWN_USERNAME'),
    password: ENV.fetch('TEST_PASSWORD')
  )
end

Given('my previous sign-in attempt was rejected because of an incorrect password') do
  @login_page.sign_in(
    username: ENV.fetch('TEST_USERNAME'),
    password: ENV.fetch('INVALID_PASSWORD')
  )
  expect(@login_page.error_message).to have_text(
    'Epic sadface: Username and password do not match any user in this service',
    exact: true
  )
  expect(@login_page.displayed?).to be true
end

Then('I should not see a login validation message') do
  expect(@login_page.validation_message_hidden?).to be true
end

When('I attempt to sign in without a {string}') do |missing_field|
  case missing_field
  when 'username'
    @login_page.sign_in(
      username: '',
      password: ENV.fetch('TEST_PASSWORD')
    )
  when 'password'
    @login_page.sign_in(
      username: ENV.fetch('TEST_USERNAME'),
      password: ''
    )
  else
    raise ArgumentError, "Unsupported required field: #{missing_field}"
  end
end

Then('I should see the login validation message {string}') do |message|
  expect(@login_page.error_message).to have_text(
    message,
    exact: true
  )
end
