class OpenWeatherClient
  attr_reader :current_temp, :todays_low, :todays_high, :raw_data

  def initialize
    @client = OpenWeather::Client.new(api_key: api_key)
    @api_response = nil
  end

  def call(lat:, lng:)
    @api_response = @client.one_call(lat: lat, lon: lng, units: "imperial")
    self
  rescue StandardError => e
    raise "Error calling OpenWeather API: #{e.class} - #{e.message}"
  end

  def current_temp
    weather.current.temp
  end

  def todays_low
    weather.daily.first.temp.min
  end

  def todays_high
    weather.daily.first.temp.max
  end

  def next_days_temps(days: 3)
    raise ArgumentError, "days must be between 1 and 7" unless days.between?(1, 7)

    weather.daily.drop(1).take(days).map do |day|
      {
        date: day.dt,
        min: day.temp.min,
        max: day.temp.max
      }
    end
  end

  def raw_data
    @api_response
  end

private
  def weather
    raise "API has not been called yet. Call .call(lat:, lng:) before accessing weather data" unless @api_response
    @api_response
  end

  def api_key
    Rails.application.credentials[:openweather_api_key]
  end
end