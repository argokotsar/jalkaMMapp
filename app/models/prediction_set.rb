class PredictionSet < ApplicationRecord
  belongs_to :user
  belongs_to :league
  has_many :group_predictions, dependent: :destroy
  has_one :champion_prediction, dependent: :destroy
  has_many :knockout_predictions, dependent: :destroy
  has_many :score_entries, dependent: :destroy

  validates :user_id, uniqueness: { scope: :league_id }

  def total_score
    score_entries.sum(&:points)
  end

  def complete_groups?
    group_predictions.count == League::GROUPS.size &&
      group_predictions.all?(&:complete?) &&
      group_predictions.where(third_place_qualifier: true).count == 8 &&
      champion_prediction.present?
  end
end
