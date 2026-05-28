class MaintenanceRequest < ApplicationRecord
  belongs_to :account
  belongs_to :unit
  belongs_to :lease, optional: true
  belongs_to :renter, optional: true

  has_many_attached :photos

  enum :category, {
    water: 0,
    electricity: 1,
    appliance_repair: 2,
    furniture_repair: 3,
    plumbing: 4,
    cleaning: 5,
    other: 6
  }, default: :other
  enum :priority, { low: 0, medium: 1, high: 2, urgent: 3 }, default: :medium
  enum :status, { open: 0, in_progress: 1, completed: 2, rejected: 3, cancelled: 4 }, default: :open

  validates :title, :description, :category, :priority, :status, presence: true
  validates :estimated_amount, :final_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
