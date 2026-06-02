class Membership < ApplicationRecord
  belongs_to :user
  belongs_to :league

  validates :role, inclusion: { in: %w[ admin player ] }
  validates :user_id, uniqueness: { scope: :league_id }
end
