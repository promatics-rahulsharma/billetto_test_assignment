class BillettoEvent < ApplicationRecord
    validates :external_id, presence: true, uniqueness: true
    validates :title, presence: true
  
    # helper accessors for common fields
    def price_cents
      raw_payload.dig(:minimum_price, :amount_in_cents)
    end
  
    def organiser_name
      raw_payload.dig(:organiser, :name)
    end
  end
  