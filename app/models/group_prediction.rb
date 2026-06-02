class GroupPrediction < ApplicationRecord
  belongs_to :prediction_set

  validates :group_label, presence: true
  validates :group_label, uniqueness: { scope: :prediction_set_id }
  validate :positions_are_unique_team_ids

  def team_ids
    Array(positions).map(&:to_i)
  end

  def teams
    Team.where(id: team_ids).index_by(&:id).then { |index| team_ids.filter_map { index[_1] } }
  end

  def complete?
    team_ids.size == 4 && team_ids.uniq.size == 4
  end

  private
    def positions_are_unique_team_ids
      errors.add(:positions, "must contain four unique teams") unless complete?
    end
end
