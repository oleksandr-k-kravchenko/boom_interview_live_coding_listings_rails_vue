module BookingApi
  class AuthApi < BaseApi
    PATH = 'auth/token'

    def initialize; end

    def fetch_token
      response = connection.post(PATH) do |req|
        req.body = {
          client_id: Configuration.client_id,
          client_secret: Configuration.client_secret
        }.to_json
      end
      response.body
    end
  end
end