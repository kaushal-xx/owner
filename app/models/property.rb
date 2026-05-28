class Property < ApplicationRecord
  belongs_to :account

  has_many :units, dependent: :destroy
  has_many_attached :photos

  enum :property_type, { residential: 0, commercial: 1, mixed_use: 2, other: 3 }, default: :residential

  validates :name, :property_type, presence: true
end
