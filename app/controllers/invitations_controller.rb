class InvitationsController < ApplicationController
  before_action :authenticate, only: :create

  def show
    @league = League.find_by!(invite_token: params[:token])
    unless current_user
      session[:return_to] = invitation_path(@league.invite_token)
      redirect_to new_session_path
    end
  end

  def create
    league = League.find_by!(invite_token: params[:token])
    membership = league.memberships.find_or_create_by!(user: current_user) do |record|
      record.role = "player"
    end
    PredictionSet.find_or_create_by!(user: current_user, league:)

    redirect_to league, notice: membership.previously_new_record? ? "Liitusid liigaga." : "Oled juba selles liigas."
  end
end
