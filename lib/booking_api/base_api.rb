module BookingApi
  class BaseApi
    BASE_URL = 'https://app.boomnow.com/open_api/v1'

    def initialize(auth_token)
      @auth_token = auth_token
    end

    private

    attr_reader :auth_token

    def connection
      Faraday.new(url: BASE_URL) do |conn|
        conn.headers['Accept'] = 'application/json'
        conn.headers['Content-Type'] = 'application/json'
        conn.response :json, content_type: /\bjson$/ # Automatically parse JSON responses
        conn.adapter Faraday.default_adapter
        conn.use Middleware::ErrorHandler
      end
    end
  end
end