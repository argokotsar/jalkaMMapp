class Scorekeeper
  GROUP_WINNER = 6
  GROUP_SECOND = 4
  QUALIFIED_WRONG_POSITION = 2
  THIRD_PLACE_QUALIFIER = 3
  PERFECT_GROUP = 5
  CHAMPION = 15
  KNOCKOUT_POINTS = {
    "r32" => 4,
    "r16" => 6,
    "quarterfinal" => 8,
    "semifinal" => 12,
    "final" => 20
  }.freeze
  WIN_METHOD = 1

  def self.refresh_all!
    PredictionSet.find_each { refresh!(_1) }
  end

  def self.refresh!(prediction_set)
    new(prediction_set).refresh!
  end

  def initialize(prediction_set)
    @prediction_set = prediction_set
  end

  def refresh!
    prediction_set.score_entries.destroy_all
    score_groups
    score_champion
    score_knockout
  end

  private
    attr_reader :prediction_set

    def score_groups
      official_positions = TournamentStandings.group_positions
      third_place_ids = TournamentStandings.third_place_qualifiers.map(&:id)

      prediction_set.group_predictions.includes(:prediction_set).find_each do |prediction|
        official_team_ids = official_positions[prediction.group_label].map(&:id)
        next if official_team_ids.blank?

        points = 0
        predicted_ids = prediction.team_ids

        points += GROUP_WINNER if predicted_ids[0] == official_team_ids[0]
        points += GROUP_SECOND if predicted_ids[1] == official_team_ids[1]

        official_qualified = official_team_ids.first(2) + third_place_ids
        predicted_ids.first(3).each_with_index do |team_id, index|
          next if team_id == official_team_ids[index]
          points += QUALIFIED_WRONG_POSITION if official_qualified.include?(team_id)
        end

        points += THIRD_PLACE_QUALIFIER if prediction.third_place_qualifier? && third_place_ids.include?(predicted_ids[2])
        points += PERFECT_GROUP if predicted_ids == official_team_ids

        create_entry "group_#{prediction.group_label}", points, predicted: predicted_ids, official: official_team_ids
      end
    end

    def score_champion
      final = Match.where(stage: "final").includes(result: :winner).first
      return unless final&.result&.decided? && prediction_set.champion_prediction

      points = prediction_set.champion_prediction.team_id == final.result.winner_id ? CHAMPION : 0
      create_entry "champion", points, predicted: prediction_set.champion_prediction.team_id, official: final.result.winner_id
    end

    def score_knockout
      prediction_set.knockout_predictions.includes(match: :result).find_each do |prediction|
        result = prediction.match.result
        next unless result&.decided?

        points = prediction.winner_id == result.winner_id ? KNOCKOUT_POINTS.fetch(prediction.match.stage, 0) : 0
        points += WIN_METHOD if points.positive? && prediction.win_method == result.win_method

        create_entry "match_#{prediction.match.fifa_number}", points, predicted: prediction.winner_id, official: result.winner_id
      end
    end

    def create_entry(category, points, details)
      prediction_set.score_entries.create!(category:, points:, details:)
    end
end
