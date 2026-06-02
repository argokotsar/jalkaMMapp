class KnockoutPrediction < ApplicationRecord
  belongs_to :prediction_set
  belongs_to :match
  belongs_to :winner, class_name: "Team"

  validates :win_method, inclusion: { in: Result::WIN_METHODS }, allow_blank: true
  validates :prediction_set_id, uniqueness: { scope: :match_id }
end
