class ListingsController < BaseApiController
  def index
    listings = BookingApi::ListingsApi.new(booking_access_token).fetch_listings(**listing_params)
    render json: { listings: listings }, status: :ok
  end

  private

  def listing_params
    params.permit(:adults, :check_in, :check_out, :children, :city)
  end
end
