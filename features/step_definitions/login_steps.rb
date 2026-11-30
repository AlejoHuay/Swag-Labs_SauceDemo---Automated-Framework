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
end

When('I sign in with valid credentials for a locked-out user') do
  @login_page.sign_in(
    username: ENV.fetch('LOCKED_OUT_USERNAME'),
    password: ENV.fetch('TEST_PASSWORD')
  )
end

Then ('I should be informed that my account is locked') do
  expect(@login_page.error_message).to have_text(
    'Epic sadface: Sorry, this user has been locked out.',
    exact: true
  )
end

Then ('I should remain on the login page') do
  expect(page).to have_current_path('/')
end

When('I sign in as a standard user with an incorrect password') do
  @login_page.sign_in(
    username: ENV.fetch('TEST_USERNAME'),
    password: ENV.fetch('INVALID_PASSWORD')
  )
end

Then ('I should be informed that my credentials are invalid') do
  expect(@login_page.error_message).to have_text(
    'Epic sadface: Username and password do not match any user in this service',
    exact: true
  )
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