class InspectionReport < ApplicationRecord
  belongs_to :account
  belongs_to :lease
  belongs_to :unit
  belongs_to :renter

  has_many :inspection_items, dependent: :destroy
  has_many_attached :photos
  has_one_attached :signature_image

  enum :report_type, { move_in: 0, move_out: 1, periodic: 2 }, default: :move_in
  enum :status, { draft: 0, pending_renter_review: 1, approved: 2, disputed: 3 }, default: :draft

  validates :report_type, :status, presence: true
  validates :approved_by_name, presence: true, if: :approved?
  validates :approved_at, presence: true, if: :approved?
end
