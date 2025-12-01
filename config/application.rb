require_relative "boot"

require "rails/all"

require_relative "../app/domain/application_command_bus"




# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module BillettoApp
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.1

    
    config.autoload_lib(ignore: %w[assets tasks])

    config.autoload_paths << Rails.root.join("app/read_models")
    config.eager_load_paths << Rails.root.join("app/read_models")

    config.autoload_paths << Rails.root.join("app/domain")
    config.eager_load_paths << Rails.root.join("app/domain")
    
   

    #  %w[
    #     app/domain
    #     app/read_models
    #   ].each do |path|
    #     config.autoload_paths << Rails.root.join(path)
    #     config.eager_load_paths << Rails.root.join(path)
    #   end


    config.command_bus = ApplicationCommandBus.new

    config.to_prepare do
      Rails.configuration.event_store = RailsEventStore::Client.new
      ApplicationSubscriptions.build(Rails.configuration.event_store)
    end
  end
end
