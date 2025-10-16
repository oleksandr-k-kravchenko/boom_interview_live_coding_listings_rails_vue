module BookingApi
  class ListingsApi < BaseApi
    PATH = 'listings'

    def fetch_listings(**query_params)
      response = connection.get(PATH) do |req|
        req.headers['Authorization'] = "Bearer #{auth_token}"
        req.params.merge!(query_params)
      end
      response.body['listings']
    end
  end
end