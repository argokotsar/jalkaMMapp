class User < ApplicationRecord
  has_many :memberships, dependent: :destroy
  has_many :leagues, through: :memberships
  has_many :prediction_sets, dependent: :destroy

  normalizes :email, with: -> { _1.strip.downcase }

  validates :name, :email, presence: true
  validates :email, uniqueness: true

  def administers?(league)
    admin? || memberships.exists?(league:, role: "admin")
  end
end
