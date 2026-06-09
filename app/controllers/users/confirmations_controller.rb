class Users::ConfirmationsController < Devise::ConfirmationsController
  def show
    self.resource = resource_class.confirm_by_token(params[:confirmation_token])

    if resource.errors.empty?
      redirect_to new_user_session_path, notice: "Your account has been confirmed! Please sign in."
    else
      redirect_to new_user_confirmation_path, alert: "Confirmation link is invalid or has expired."
    end
  end
end
