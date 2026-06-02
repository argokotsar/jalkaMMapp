class LeaguesController < ApplicationController
  before_action :authenticate
  before_action :set_league, only: :show

  def index
    @leagues = current_user.leagues.order(:name)
  end

  def show
    @prediction_set = PredictionSet.find_or_create_by!(user: current_user, league: @league)
    @leaderboard = @league.leaderboard
    @matches = Match.chronologically.includes(:home_team, :away_team, :result).limit(8)
  end

  def new
    @league = League.new(lock_at: Time.zone.parse("2026-06-11 19:00"))
  end

  def create
    @league = League.create!(league_params)
    @league.memberships.create!(user: current_user, role: "admin")
    redirect_to @league, notice: "Liiga loodud."
  end

  private
    def set_league
      @league = current_user.leagues.find(params[:id])
    end

    def league_params
      params.require(:league).permit(:name, :lock_at)
    end
end
