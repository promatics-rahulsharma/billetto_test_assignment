module Imports
    class FetchBillettoEvents
      include Command
      include Command::Executable
  
      
      # # Parameters
      # attribute :limit, Integer, default: 100
      # attribute :after, String,  default: nil
  
      # validates :limit, presence: true

      attr_reader :limit, :after

      def initialize(limit: 100, after: nil, **_)
        @limit = limit.to_i > 0 ? limit.to_i : 100
        @after = after
      end
  
  
    
      def call
        Imports::BillettoImportService
          .new
          .fetch_and_import(limit: @limit, after: @after)
      end
    end
  end
  