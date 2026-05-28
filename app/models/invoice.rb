class Invoice < ApplicationRecord
  belongs_to :account
  belongs_to :lease
  belongs_to :renter

  has_many :invoice_items, dependent: :destroy
  has_many :payments, dependent: :restrict_with_error

  enum :status, { draft: 0, issued: 1, partially_paid: 2, paid: 3, overdue: 4, cancelled: 5 }, default: :draft

  validates :number, :due_date, :status, presence: true
  validates :number, uniqueness: { scope: :account_id }
  validates :subtotal, :total, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
