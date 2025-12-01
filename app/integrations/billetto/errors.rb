module Billetto
    module Errors
      class ApiError < StandardError; end
      class NetworkError < StandardError; end
      class InvalidResponse < StandardError; end
    end
  end
  