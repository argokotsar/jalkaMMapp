class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_or_initialize_by(email: session_params[:email])
    user.name = session_params[:name].presence || user.name || session_params[:email].split("@").first
    user.save!

    session[:user_id] = user.id
    redirect_to after_login_path, notice: "Oled sisse logitud."
  end

  def destroy
    reset_session
    redirect_to new_session_path, notice: "Oled välja logitud."
  end

  private
    def session_params
      params.require(:user).permit(:name, :email)
    end

    def after_login_path
      session.delete(:return_to).presence || leagues_path
    end
end
