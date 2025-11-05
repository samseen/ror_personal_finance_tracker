require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module FinanceTracker
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true
    
    config.middleware.use ActionDispatch::Cookies
    config.middleware.use ActionDispatch::Session::CookieStore
    
    config.middleware.insert_before 0, Rack::Cors do
      allow do
        origins '*'
        resource '*',
          headers: :any,
          methods: [:get, :post, :put, :patch, :delete, :options, :head],
          credentials: false
      end
    end
  end
end


