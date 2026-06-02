class KnockoutPredictionsController < ApplicationController
  before_action :authenticate
  before_action :set_league
  before_action :set_prediction_set

  def edit
    @matches = Match.knockout.chronologically.includes(:home_team, :away_team, :result)
  end

  def update
    PredictionSet.transaction do
      params.fetch(:matches, {}).each do |match_id, values|
        match = Match.find(match_id)
        next if match.kickoff_at.present? && Time.current >= match.kickoff_at
        next if values[:winner_id].blank?

        prediction = @prediction_set.knockout_predictions.find_or_initialize_by(match:)
        prediction.winner_id = values[:winner_id]
        prediction.win_method = values[:win_method]
        prediction.save!
      end
    end

    Scorekeeper.refresh!(@prediction_set)
    redirect_to @league, notice: "Knockout ennustused salvestatud."
  end

  private
    def set_league
      @league = current_user.leagues.find(params[:league_id])
    end

    def set_prediction_set
      @prediction_set = PredictionSet.find_or_create_by!(user: current_user, league: @league)
    end
end
