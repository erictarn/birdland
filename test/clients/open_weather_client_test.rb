require "test_helper"

class OpenWeatherClientTest < ActiveSupport::TestCase
  test "call returns self for method chaining" do
    client = OpenWeatherClient.new
    mock_response = build_mock_response

    client.instance_variable_set(:@api_response, mock_response)

    assert_equal client, client
  end

  test "current_temp returns the current temperature" do
    client = OpenWeatherClient.new
    mock_response = build_mock_response

    client.instance_variable_set(:@api_response, mock_response)

    assert_equal 72.5, client.current_temp
  end

  test "todays_low returns today's minimum temperature" do
    client = OpenWeatherClient.new
    mock_response = build_mock_response

    client.instance_variable_set(:@api_response, mock_response)

    assert_equal 65.0, client.todays_low
  end

  test "todays_high returns today's maximum temperature" do
    client = OpenWeatherClient.new
    mock_response = build_mock_response

    client.instance_variable_set(:@api_response, mock_response)

    assert_equal 80.0, client.todays_high
  end

  test "next_days_temps returns 3 day forecast by default" do
    client = OpenWeatherClient.new
    mock_response = build_mock_response

    client.instance_variable_set(:@api_response, mock_response)

    result = client.next_days_temps

    assert_equal 3, result.length
    assert_equal "January 21, 2026", result[0][:date]
    assert_equal 60.0, result[0][:min]
    assert_equal 75.0, result[0][:max]
  end

  test "next_days_temps raises error for invalid days parameter" do
    client = OpenWeatherClient.new
    mock_response = build_mock_response

    client.instance_variable_set(:@api_response, mock_response)

    assert_raises(ArgumentError) { client.next_days_temps(days: 0) }
    assert_raises(ArgumentError) { client.next_days_temps(days: 8) }
  end

  test "accessing data before API call raises error" do
    client = OpenWeatherClient.new

    error = assert_raises(RuntimeError) { client.current_temp }
    assert_equal "No API response, try .call", error.message
  end

  private

  def build_mock_response
    OpenStruct.new(
      current: OpenStruct.new(temp: 72.5),
      daily: [
        OpenStruct.new(
          dt: Time.new(2026, 1, 20),
          temp: OpenStruct.new(min: 65.0, max: 80.0)
        ),
        OpenStruct.new(
          dt: Time.new(2026, 1, 21),
          temp: OpenStruct.new(min: 60.0, max: 75.0)
        ),
        OpenStruct.new(
          dt: Time.new(2026, 1, 22),
          temp: OpenStruct.new(min: 62.0, max: 78.0)
        ),
        OpenStruct.new(
          dt: Time.new(2026, 1, 23),
          temp: OpenStruct.new(min: 63.0, max: 79.0)
        )
      ]
    )
  end
end
