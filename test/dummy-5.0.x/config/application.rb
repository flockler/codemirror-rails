require_relative 'boot'

require 'rails/all'

# Explicitly require sprockets for Rails 7+ compatibility
begin
  require 'sprockets/railtie'
rescue LoadError
  # sprockets-rails not available
end

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)
require "codemirror-rails"

module Dummy
  class Application < Rails::Application
    # Settings in config/environments/* take precedence over those specified here.
    # Application configuration should go into files in config/initializers
    # -- all .rb files in that directory are automatically loaded.
  end
end
