# birdland
A weather report app
[https://birdlandweather.de](https://birdlandweather.de)

### ZipLatLng
ActiveRecord model that has the Latitude and Logitude coordinates for a zip code

/db/seeds/zip_lat_lng.csv - Raw data from [US Census](https://www.census.gov/geographies/reference-files/time-series/geo/gazetteer-files.html)

~~/db/migrate/xxxxx_import_zip_lat_lng_data.rb - Imports that data as ZipLatLng ActiveRecord objects~~
Moved to seed.rb for deployment

### OpenWeatherClient
Wraps [Open Weather API](https://openweathermap.org/api), parses and provides convenient methods to access the specific data that's needed, error handling for API call

call(lat, lng) - calls the API with latitude and longitude coordinates as input, returns JSON data and self to allow method chaining

current_temp, todays_low, todays_high, next_days_temps(days: 3) - attributes that encapsulates data from API JSON file, uses private method weather for error handling

next_days_temps(days: 3) - returns the weather forecast for the next x days (defaults to 3, error checked for 1-7), returns an array of hashes { date: 2026-01-21 20:00:00 UTC, min: 11.1, max: 22.2 }

raw_data - helper method, returns raw json from API call, not currently used

weather - private method guards access to API response

### WeatherService
"Repository" between Controller and OpenWeatherClient to check if weather data for a lat lng coordinate has been cached, calls the API and caches the result for 30 mins if not, returns cache if exists. Currently uses Rails cache which is not "production ready," to do move to redis.

Returns/Caches (only data that's needed for performance):
````
{
  current_temp: 22.2,
  todays_low: 11.1,
  todays_high: 33.3,
  next_days_temps: [{ date: 2026-01-21 20:00:00 UTC, min: 11.1, max: 22.2 }, { date: 2026-01-21 20:00:00 UTC, min: 33.3, max: 44.4 }, ...],
  from_cache: true/false
}
````
