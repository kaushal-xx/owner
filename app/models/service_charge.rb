class ServiceCharge < ApplicationRecord
  belongs_to :account
  belongs_to :lease, optional: true
  belongs_to :unit, optional: true

  enum :charge_type, { monthly: 0, quarterly: 1, yearly: 2, one_time: 3, usage_based: 4 }, default: :one_time

  validates :name, :charge_type, :amount, presence: true
  validates :amount, numericality: { greater_than_or_equal_to: 0 }
  validate :lease_or_unit_present

  private

  def lease_or_unit_present
    return if lease_id.present? || unit_id.present?

    errors.add(:base, "service charge must belong to a lease or unit")
  end
end
