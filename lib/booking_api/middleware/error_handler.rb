module BookingApi
  module Middleware
    class ErrorHandler < Faraday::Middleware
      def on_complete(response)
        case response[:status]
        when 403
          raise Errors::ForbiddenError, 'Access denied (403 Forbidden)'
        when 400..499
          raise Errors::ApiError, "Client error: #{response[:status]} - #{response[:body]}"
        when 500..599
          raise Errors::ApiError, "Server error: #{response[:status]} - #{response[:body]}"
        end
      end
    end
  end
end