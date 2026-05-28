class Renter < ApplicationRecord
  belongs_to :account

  has_many :leases, dependent: :restrict_with_error
  has_many :inspection_reports, dependent: :restrict_with_error
  has_many :maintenance_requests, dependent: :nullify
  has_many :invoices, dependent: :restrict_with_error
  has_many_attached :documents

  enum :status, { prospective: 0, active: 1, inactive: 2, blocked: 3 }, default: :prospective

  validates :full_name, :status, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
end
