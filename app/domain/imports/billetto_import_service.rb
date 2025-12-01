module Imports
    class BillettoImportService
      # event_store is Rails.configuration.event_store
      def initialize(adapter: Rails.configuration.billetto, event_store: Rails.configuration.event_store)
        @adapter = adapter
        @event_store = event_store
      end
  
      # fetch one page and ingest
      def fetch_and_import(limit: 100, after: nil)
        payload = adapter.list_events(limit: limit, after: after)
        imported = 0
        errors = []
      #  puts "payload data #{payload}"
      puts "payload data fetched.. limit=#{limit}, count=#{(payload[:data] || []).size}"

        (payload[:data] || []).each do |raw|
          begin
            # puts "RAW EVENT: #{raw.inspect}"  
            upsert_event_from_raw(raw)
            imported += 1
          rescue => e
            errors << { external_id: raw[:id], error: e.message }
          end
        end
  

      publish_public_events_fetched(payload, imported)
  
        { imported: imported, errors: errors, next_url: payload[:next_url] }
      end
  
      private
  
      attr_reader :adapter, :event_store
  
      # add or update event in read-model,external_id unique index
      def upsert_event_from_raw(raw)
        attrs = map_raw_to_attrs(raw)
        #  puts "attrs #{attrs}"
  
        BillettoEvent.transaction(requires_new: true) do
          # Use upsert to avoid race conditions and ensure idempotency
          BillettoEvent.upsert(
            {
              external_id: attrs[:external_id],
              title: attrs[:title],
              description: attrs[:description],
              url: attrs[:url],
              image_link: attrs[:image_link],
              startdate: attrs[:startdate],
              enddate: attrs[:enddate],
              availability: attrs[:availability],
              raw_payload: attrs[:raw_payload],
              updated_at: Time.current,
              created_at: Time.current
            },
            unique_by: :external_id
          )
        end
  
     
      publish_single_event_imported(attrs)
      end

    # DOMAIN EVENTS
    def publish_public_events_fetched(payload, imported)
      event_store.publish(
        Imports::PublicEventsFetched.strict(
          data: {
            fetched_at: Time.current.utc,
            count: imported,
            next_url: payload[:next_url]
          }
        )
      )
    end

    def publish_single_event_imported(attrs)
      event_store.publish(
        Imports::PublicEventImported.strict(
          data: {
            external_id: attrs[:external_id],
            title: attrs[:title],
            startdate: attrs[:startdate]
          }
        )
      )
    end
  
      # Map the API raw payload to our DB columns
      def map_raw_to_attrs(raw)
        {
          external_id: raw[:id].to_s,
          title: raw[:title].to_s,
          description: raw[:description].to_s,
          url: raw[:url].to_s,
          image_link: raw[:image_link].to_s,
          startdate: parse_datetime(raw[:startdate]),
          enddate: parse_datetime(raw[:enddate]),
          availability: raw[:availability] == true,
          raw_payload: raw
        }
      end
  
      def parse_datetime(v)
        return nil if v.nil?
        Time.parse(v) rescue nil
      end
    end
  end
  