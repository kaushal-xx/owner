class Lease < ApplicationRecord
  belongs_to :account
  belongs_to :unit
  belongs_to :renter

  has_many :inspection_reports, dependent: :restrict_with_error
  has_many :service_charges, dependent: :destroy
  has_many :maintenance_requests, dependent: :nullify
  has_many :invoices, dependent: :restrict_with_error
  has_many_attached :documents

  enum :billing_cycle, { monthly: 0, quarterly: 1, yearly: 2 }, default: :monthly
  enum :status, { draft: 0, active: 1, ended: 2, cancelled: 3 }, default: :draft

  validates :start_date, :rent_amount, :billing_cycle, :status, presence: true
  validates :rent_amount, :deposit_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validate :end_date_after_start_date

  private

  def end_date_after_start_date
    return if start_date.blank? || end_date.blank? || end_date >= start_date

    errors.add(:end_date, "must be on or after the start date")
  end
end
