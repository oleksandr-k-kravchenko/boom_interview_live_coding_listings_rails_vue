module BookingApi
  class Configuration
    class << self
      def client_id
        ENV['BOOKING_CLIENT_ID']
      end

      def client_secret
        ENV['BOOKING_CLIENT_SECRET']
      end
    end
  end
end