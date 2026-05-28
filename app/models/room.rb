class Room < ApplicationRecord
  belongs_to :account
  belongs_to :unit

  has_many :inventory_items, dependent: :destroy

  enum :room_type, {
    bedroom: 0,
    hall: 1,
    bathroom: 2,
    kitchen: 3,
    balcony: 4,
    storage: 5,
    parking: 6,
    other: 7
  }, default: :other

  validates :name, :room_type, presence: true
end
