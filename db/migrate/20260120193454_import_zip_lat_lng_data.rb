class ImportZipLatLngData < ActiveRecord::Migration[8.1]
  def up
    # Data import moved to db/seeds.rb
    # Run: rails db:seed to import zip code data
  end

  def down
    # No-op: data management is now handled by seeds
  end
end
