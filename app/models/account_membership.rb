class AccountMembership < ApplicationRecord
  belongs_to :account
  belongs_to :user

  enum :role, { owner: 0, manager: 1, staff: 2, accountant: 3 }, default: :owner

  validates :role, presence: true
  validates :user_id, uniqueness: { scope: :account_id }
end
