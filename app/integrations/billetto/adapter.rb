require "faraday"
require "faraday/retry"

module Billetto
  class Adapter

    BASE_URL = ENV.fetch("BILLETTO_BASE_URL", "https://billetto.dk/api/v3/public")


    def initialize(api_keypair)
      @api_keypair = api_keypair

      @client = Faraday.new(BASE_URL) do |f|
        f.request :retry, max: 3, interval: 0.5
        f.response :json
        f.adapter Faraday.default_adapter
      end
    end

    def list_events(limit: 10, after: nil)
      params = { limit: limit }
      params[:after] = after if after

      full_url = "#{@client.url_prefix}/events?#{params.to_query}"
     puts ">>> Calling URL: #{full_url}"

      response = @client.get("events", params) do |req|
        req.headers["Accept"] = "application/json"
        req.headers["Api-Keypair"] = @api_keypair
      end

      raise Billetto::Errors::ApiError, response.body unless response.success?

      response.body.deep_symbolize_keys
    end
  end
end
