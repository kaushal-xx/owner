class Payment < ApplicationRecord
  belongs_to :account
  belongs_to :invoice

  enum :payment_method, { cash: 0, bank_transfer: 1, card: 2, upi: 3, cheque: 4, other: 5 }, default: :cash

  validates :amount, :paid_at, :payment_method, presence: true
  validates :amount, numericality: { greater_than: 0 }
end
