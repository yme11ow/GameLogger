class HomeController < ApplicationController
  def index
    redirect_to games_path if user_signed_in? && current_user.confirmed?
  end
end
