class InspectionItem < ApplicationRecord
  belongs_to :account
  belongs_to :inspection_report
  belongs_to :inventory_item, optional: true

  has_many_attached :photos

  enum :condition, { brand_new: 0, good: 1, fair: 2, damaged: 3, missing: 4 }, default: :good
  enum :renter_response, { not_reviewed: 0, accepted: 1, disputed: 2 }, default: :not_reviewed

  validates :name, :condition, :renter_response, presence: true
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
end
