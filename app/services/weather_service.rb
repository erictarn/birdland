class WeatherService
  CACHE_EXPIRATION = 30.minutes
  CACHE_KEY_PREFIX = "weather"

  def fetch_weather(zip:, lat:, lng:, force_refresh: false)
    cache_key = build_cache_key(zip)

    Rails.cache.delete(cache_key) if force_refresh

    from_cache = Rails.cache.exist?(cache_key)

    weather_data = Rails.cache.fetch(cache_key, expires_in: CACHE_EXPIRATION) do
      client = OpenWeatherClient.new.call(lat: lat, lng: lng)
      {
        current_temp: client.current_temp,
        todays_low: client.todays_low,
        todays_high: client.todays_high,
        next_days_temps: client.next_days_temps
      }
    end

    weather_data.merge(from_cache: from_cache)
  end

  def cached?(zip)
    Rails.cache.exist?(build_cache_key(zip))
  end

  def clear_cache(zip)
    Rails.cache.delete(build_cache_key(zip))
  end

  private

  def build_cache_key(zip)
    "#{CACHE_KEY_PREFIX}_#{zip}"
  end
end