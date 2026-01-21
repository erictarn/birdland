# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'csv'

# Import zip code lat/lng data
puts "Importing zip code data..."

filename = Rails.root.join('db', 'seeds', 'zip_lat_lng.csv')

unless File.exist?(filename)
  puts "Error: CSV file not found at #{filename}"
  exit 1
end

# Skip if data already exists
if ZipLatLng.exists?
  puts "Zip code data already exists (#{ZipLatLng.count} records). Skipping import."
  puts "To re-import, first run: rails runner 'ZipLatLng.delete_all'"
else
  count = 0

  CSV.foreach(filename, headers: true) do |row|
    ZipLatLng.create!(
      zip: row['ZIP'],
      lat: row['LAT'],
      lng: row['LNG']
    )
    count += 1
    print "." if count % 1000 == 0
  end

  puts "\nSuccessfully imported #{count} zip code records"
end
