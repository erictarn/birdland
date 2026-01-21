require "test_helper"

class WeatherServiceTest < ActiveSupport::TestCase
  setup do
    Rails.cache.clear
    @service = WeatherService.new
    @zip = "95814"
    @lat = 38.5816
    @lng = -121.4944
  end

  test "fetch_weather returns weather data with from_cache false on first call" do
    mock_client = build_mock_client

    OpenWeatherClient.stub :new, mock_client do
      result = @service.fetch_weather(zip: @zip, lat: @lat, lng: @lng)

      assert_equal 72.5, result[:current_temp]
      assert_equal 65.0, result[:todays_low]
      assert_equal 80.0, result[:todays_high]
      assert_equal 3, result[:next_days_temps].length
      assert_equal false, result[:from_cache]
    end
  end

  test "fetch_weather returns cached data with from_cache true on second call" do
    mock_client = build_mock_client

    OpenWeatherClient.stub :new, mock_client do
      # First call - populates cache
      @service.fetch_weather(zip: @zip, lat: @lat, lng: @lng)

      # Second call - reads from cache
      result = @service.fetch_weather(zip: @zip, lat: @lat, lng: @lng)

      assert_equal 72.5, result[:current_temp]
      assert_equal true, result[:from_cache]
    end
  end

  test "cached? returns false when no cache exists" do
    assert_equal false, @service.cached?(@zip)
  end

  test "cached? returns true after fetch_weather is called" do
    mock_client = build_mock_client

    OpenWeatherClient.stub :new, mock_client do
      @service.fetch_weather(zip: @zip, lat: @lat, lng: @lng)

      assert_equal true, @service.cached?(@zip)
    end
  end

  test "clear_cache removes cached data" do
    mock_client = build_mock_client

    OpenWeatherClient.stub :new, mock_client do
      @service.fetch_weather(zip: @zip, lat: @lat, lng: @lng)
      assert_equal true, @service.cached?(@zip)

      @service.clear_cache(@zip)

      assert_equal false, @service.cached?(@zip)
    end
  end

  test "cache key is based on zip code" do
    mock_client = build_mock_client

    OpenWeatherClient.stub :new, mock_client do
      @service.fetch_weather(zip: "95814", lat: @lat, lng: @lng)

      assert_equal true, Rails.cache.exist?("weather_95814")
      assert_equal false, Rails.cache.exist?("weather_10001")
    end
  end

  private

  def build_mock_client
    mock_client = Minitest::Mock.new
    mock_client.expect(:call, mock_client, [{ lat: @lat, lng: @lng }])
    mock_client.expect(:current_temp, 72.5)
    mock_client.expect(:todays_low, 65.0)
    mock_client.expect(:todays_high, 80.0)
    mock_client.expect(:next_days_temps, [
      { date: "January 21, 2026", min: 60.0, max: 75.0 },
      { date: "January 22, 2026", min: 62.0, max: 78.0 },
      { date: "January 23, 2026", min: 63.0, max: 79.0 }
    ])
    mock_client
  end
end
