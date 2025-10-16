class LocationsController < BaseApiController
  def index
    cities = BookingApi::LocationsApi.new(booking_access_token).fetch_cities.select(&:presence)
    render json: { cities: cities }, status: :ok
  end
end
