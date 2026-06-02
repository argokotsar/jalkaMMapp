class League < ApplicationRecord
  GROUPS = ("A".."L").to_a.freeze

  has_many :memberships, dependent: :destroy
  has_many :users, through: :memberships
  has_many :prediction_sets, dependent: :destroy

  before_validation :set_invite_token

  validates :name, :invite_token, presence: true
  validates :invite_token, uniqueness: true

  def locked?
    lock_at.present? && Time.current >= lock_at
  end

  def leaderboard
    prediction_sets.includes(:user, :score_entries).sort_by { |prediction_set| -prediction_set.total_score }
  end

  private
    def set_invite_token
      self.invite_token ||= SecureRandom.urlsafe_base64(18)
    end
end
