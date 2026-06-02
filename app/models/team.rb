class Team < ApplicationRecord
  has_many :home_matches, class_name: "Match", foreign_key: :home_team_id, inverse_of: :home_team, dependent: :nullify
  has_many :away_matches, class_name: "Match", foreign_key: :away_team_id, inverse_of: :away_team, dependent: :nullify

  validates :name, :code, :group_label, presence: true
  validates :code, uniqueness: true

  scope :by_group, ->(group_label) { where(group_label:).order(:name) }
  scope :grouped, -> { order(:group_label, :name) }
end
