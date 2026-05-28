class InventoryItem < ApplicationRecord
  belongs_to :account
  belongs_to :unit
  belongs_to :room

  has_many :inspection_items, dependent: :restrict_with_error
  has_many_attached :photos

  enum :category, {
    furniture: 0,
    appliance: 1,
    electrical: 2,
    plumbing: 3,
    fixture: 4,
    linen: 5,
    other: 6
  }, default: :other
  enum :condition, { brand_new: 0, good: 1, fair: 2, damaged: 3, missing: 4 }, default: :good

  validates :name, :category, :condition, presence: true
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
end
