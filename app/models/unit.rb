class Unit < ApplicationRecord
  belongs_to :account
  belongs_to :property

  has_many :rooms, dependent: :destroy
  has_many :inventory_items, dependent: :destroy
  has_many :leases, dependent: :restrict_with_error
  has_many :inspection_reports, dependent: :restrict_with_error
  has_many :maintenance_requests, dependent: :restrict_with_error
  has_many_attached :photos

  enum :status, { vacant: 0, occupied: 1, maintenance: 2, unavailable: 3 }, default: :vacant

  validates :name, :status, presence: true
  validates :rent_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
