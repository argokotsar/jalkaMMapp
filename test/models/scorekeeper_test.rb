require "test_helper"

class ScorekeeperTest < ActiveSupport::TestCase
  test "scores group winner, runner up, third qualifier and perfect group" do
    league = League.create!(name: "Test", lock_at: 1.day.from_now)
    user = User.create!(name: "Player", email: "player@example.com")
    prediction_set = PredictionSet.create!(user:, league:)

    teams = %w[ A1 A2 A3 A4 ].map.with_index do |code, index|
      Team.create!(code:, name: "Team #{code}", group_label: "A").tap do |team|
        GroupPrediction.where(prediction_set:, group_label: "A").first_or_initialize
      end
    end

    GroupPrediction.create!(
      prediction_set:,
      group_label: "A",
      positions: teams.map(&:id),
      third_place_qualifier: true
    )

    create_group_match 1, teams[0], teams[1], 3, 0
    create_group_match 2, teams[2], teams[3], 2, 0
    create_group_match 3, teams[0], teams[2], 1, 0
    create_group_match 4, teams[1], teams[3], 2, 0
    create_group_match 5, teams[0], teams[3], 1, 0
    create_group_match 6, teams[1], teams[2], 1, 0

    Scorekeeper.refresh!(prediction_set)

    assert_equal 18, prediction_set.score_entries.find_by!(category: "group_A").points
  end

  private
    def create_group_match(number, home, away, home_score, away_score)
      match = Match.create!(
        fifa_number: number,
        stage: "group",
        group_label: "A",
        home_team: home,
        away_team: away,
        home_slot: home.code,
        away_slot: away.code
      )
      winner = home_score > away_score ? home : away_score > home_score ? away : nil
      Result.create!(match:, home_score:, away_score:, winner:, final: true)
    end
end
