class PasswordResetsController < ApplicationController
  def new
  end

  def create
    email = params.dig(:user, :email) || params[:email]
    @user = User.find_by(email: email&.strip&.downcase)

    if @user.present?
      PasswordMailer.with(user: @user).reset.deliver_now
    end

    redirect_to root_path, notice: "If an account with that email exists, we’ve sent a reset link."
  end

  def edit
    @user = User.find_signed!(params[:token], purpose: "password_reset")
  rescue ActiveSupport::MessageVerifier::InvalidSignature
  redirect_to sign_in_path, alert: "you have expired"
  end
  def update
    @user = User.find_signed!(params[:token], purpose: "password_reset")
    if @user.update(password_params)
     redirect_to sign_in_path, notice: "you are in hip hip hooray"
     else
     render :edit , status: :unprocessable_entity
     end
  end 
  private 

  def password_params
    params.require(:user).permit(:password , :password_confirmation)
  end

end
