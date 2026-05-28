class InvoiceItem < ApplicationRecord
  belongs_to :account
  belongs_to :invoice
  belongs_to :source, polymorphic: true, optional: true

  validates :description, :quantity, :amount, presence: true
  validates :quantity, numericality: { greater_than: 0 }
  validates :amount, numericality: { greater_than_or_equal_to: 0 }
end
