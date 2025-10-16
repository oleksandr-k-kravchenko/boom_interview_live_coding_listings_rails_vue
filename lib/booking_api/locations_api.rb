module BookingApi
  class LocationsApi < BaseApi
    PATH = 'listings/cities'

    def fetch_cities
      response = connection.get(PATH) do |req|
        req.headers['Authorization'] = "Bearer #{auth_token}"
      end
      response.body['cities']
    end
  end
end