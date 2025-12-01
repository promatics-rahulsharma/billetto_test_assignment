class ImportBillettoEventsJob < ApplicationJob
  queue_as :default

  MAX_PAGES = 100   # safe upper limit to avoid infinite loops can avoid this also

  def perform(limit: 100)
    after = nil
    pages = 0

    loop do
      break if pages >= MAX_PAGES

      Rails.logger.info("ImportBillettoEventsJob: fetching events (page #{pages + 1})")

      result = Rails.configuration.command_bus.call(
        Imports::FetchBillettoEvents.new(limit: limit, after: after)
      )

      pages += 1

      # Stop on last page
      break if result[:next_url].blank?

      # Extract next "after" 
      uri  = URI(result[:next_url])
      q    = Rack::Utils.parse_query(uri.query)
      after = q["after"]

      break if after.blank?
    end

  rescue => e
    Rails.logger.error("ImportBillettoEventsJob failed: #{e.class} #{e.message}")
    Rails.logger.error(e.backtrace.first(10).join("\n"))
    raise e
  end
end

  