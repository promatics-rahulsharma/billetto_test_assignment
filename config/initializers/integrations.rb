Rails.configuration.to_prepare do
    Rails.configuration.billetto = Billetto::Adapter.new(
      Rails.application.credentials.dig(:billetto, :api_keypair) ||
      ENV["BILLETTO_API_KEYPAIR"]
    )
  end
  