class PredictionsController < ApplicationController
  before_action :authenticate
  before_action :set_league
  before_action :set_prediction_set

  def edit
    @teams_by_group = Team.grouped.group_by(&:group_label)
  end

  def update
    if @league.locked?
      redirect_to @league, alert: "Alagrupi ennustused on lukus."
      return
    end

    PredictionSet.transaction do
      third_place_groups = Array(params[:third_place_groups])
      raise ActiveRecord::RecordInvalid.new(@prediction_set), "Vali täpselt 8 kolmanda koha edasipääsejat." unless third_place_groups.size == 8

      League::GROUPS.each do |group|
        prediction = @prediction_set.group_predictions.find_or_initialize_by(group_label: group)
        prediction.positions = Array(params[:groups]&.[](group)&.fetch(:positions, [])).reject(&:blank?).map(&:to_i)
        prediction.third_place_qualifier = third_place_groups.include?(group)
        prediction.save!
      end

      champion = @prediction_set.champion_prediction || @prediction_set.build_champion_prediction
      champion.team_id = params[:champion_team_id]
      champion.save!
    end

    Scorekeeper.refresh!(@prediction_set)
    redirect_to @league, notice: "Ennustus salvestatud."
  rescue ActiveRecord::RecordInvalid => error
    @teams_by_group = Team.grouped.group_by(&:group_label)
    flash.now[:alert] = error.record.errors.full_messages.to_sentence.presence || error.message
    render :edit, status: :unprocessable_entity
  end

  private
    def set_league
      @league = current_user.leagues.find(params[:league_id])
    end

    def set_prediction_set
      @prediction_set = PredictionSet.find_or_create_by!(user: current_user, league: @league)
    end
end
