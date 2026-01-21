class WeatherController < ApplicationController
  def index
    if params[:zip].present?
      zll = ZipLatLng.find_by(zip: params[:zip])

      if zll
        result = WeatherService.new.fetch_weather(zip: params[:zip], lat: zll.lat, lng: zll.lng)
        @weather = result
      else
        @error = "Zip code not found"
      end
    end
  end
end