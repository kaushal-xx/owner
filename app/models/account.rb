class Account < ApplicationRecord
  has_many :account_memberships, dependent: :destroy
  has_many :users, through: :account_memberships
  has_many :properties, dependent: :destroy
  has_many :units, dependent: :destroy
  has_many :renters, dependent: :destroy
  has_many :leases, dependent: :destroy
  has_many :rooms, dependent: :destroy
  has_many :inventory_items, dependent: :destroy
  has_many :inspection_reports, dependent: :destroy
  has_many :service_charges, dependent: :destroy
  has_many :maintenance_requests, dependent: :destroy
  has_many :invoices, dependent: :destroy
  has_many :payments, dependent: :destroy

  enum :status, { active: 0, suspended: 1, archived: 2 }, default: :active

  validates :name, presence: true
  validates :contact_email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
end
