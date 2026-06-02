module Admin
  class MatchesController < ApplicationController
    before_action :authenticate
    before_action :require_admin
    before_action :set_match, only: [ :edit, :update ]

    def index
      @matches = Match.chronologically.includes(:home_team, :away_team, :result)
    end

    def edit
      @result = @match.result || @match.build_result
    end

    def update
      @result = @match.result || @match.build_result
      @result.update!(result_params)
      redirect_to admin_matches_path, notice: "Tulemus salvestatud ja punktid uuendatud."
    rescue ActiveRecord::RecordInvalid
      render :edit, status: :unprocessable_entity
    end

    private
      def set_match
        @match = Match.find(params[:id])
      end

      def result_params
        params.require(:result).permit(:home_score, :away_score, :winner_id, :win_method, :final, :source)
      end
  end
end
