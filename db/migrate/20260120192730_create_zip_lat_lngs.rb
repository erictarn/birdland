class CreateZipLatLngs < ActiveRecord::Migration[8.1]
  def change
    create_table :zip_lat_lngs do |t|
      t.string :zip, null: false
      t.decimal :lat, precision: 10, scale: 6, null: false
      t.decimal :lng, precision: 10, scale: 6, null: false
    end

    add_index :zip_lat_lngs, :zip, unique: true
  end
end
