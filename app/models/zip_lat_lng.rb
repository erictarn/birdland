class ZipLatLng < ApplicationRecord
  validates :zip, presence: true, uniqueness: true, format: { with: /\A\d{5}\z/, message: "must be exactly 5 digits" }
  validates :lat, presence: true, numericality: { greater_than_or_equal_to: -90, less_than_or_equal_to: 90 }
  validates :lng, presence: true, numericality: { greater_than_or_equal_to: -180, less_than_or_equal_to: 180 }
end