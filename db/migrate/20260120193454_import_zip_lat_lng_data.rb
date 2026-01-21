class ImportZipLatLngData < ActiveRecord::Migration[8.1]
  def up
    require 'csv'

    filename = Rails.root.join('db', 'seeds', 'zip_lat_lng.csv')

    CSV.foreach(filename, headers: true) do |row|
      ZipLatLng.create!(
        zip: row['ZIP'],
        lat: row['LAT'],
        lng: row['LNG']
      )
    end
  end

  def down
    ZipLatLng.delete_all
  end
end
