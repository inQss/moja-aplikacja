class RegistrationsController < ApplicationController
  allow_unauthenticated_access

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    first_user = User.count.zero?

    created = User.transaction do
      if @user.save
        Task.where(user_id: nil).update_all(user_id: @user.id) if first_user
        true
      else
        false
      end
    end

    if created
      start_new_session_for(@user)
      redirect_to root_path, notice: "Account created successfully."
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def user_params
    params.require(:user).permit(:email_address, :password, :password_confirmation)
  end
end
