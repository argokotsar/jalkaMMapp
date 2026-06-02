class ScoreEntry < ApplicationRecord
  belongs_to :prediction_set

  validates :category, presence: true
  validates :points, numericality: { only_integer: true }
end
