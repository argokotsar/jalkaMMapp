class ChampionPrediction < ApplicationRecord
  belongs_to :prediction_set
  belongs_to :team

  validates :prediction_set_id, uniqueness: true
end
