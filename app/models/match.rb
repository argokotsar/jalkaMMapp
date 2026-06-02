class Match < ApplicationRecord
  belongs_to :home_team, class_name: "Team", optional: true
  belongs_to :away_team, class_name: "Team", optional: true
  has_one :result, dependent: :destroy
  has_many :knockout_predictions, dependent: :destroy

  STAGES = %w[ group r32 r16 quarterfinal semifinal third_place final ].freeze

  validates :fifa_number, :stage, presence: true
  validates :fifa_number, uniqueness: true
  validates :stage, inclusion: { in: STAGES }

  scope :chronologically, -> { order(:kickoff_at, :fifa_number) }
  scope :group_stage, -> { where(stage: "group") }
  scope :knockout, -> { where.not(stage: "group") }

  def title
    "#{home_team&.name || home_slot} vs #{away_team&.name || away_slot}"
  end
end
