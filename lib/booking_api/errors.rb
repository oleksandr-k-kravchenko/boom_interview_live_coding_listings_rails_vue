module BookingApi
  module Errors
    class ApiError < StandardError; end
    class ForbiddenError < ApiError; end
  end
end
