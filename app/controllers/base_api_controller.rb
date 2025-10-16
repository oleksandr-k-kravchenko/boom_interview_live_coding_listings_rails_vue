class BaseApiController < ApplicationController
  private

  def booking_access_token
    @booking_access_token ||= BookingApi::AuthApi.new.fetch_token['access_token']
  end
end
