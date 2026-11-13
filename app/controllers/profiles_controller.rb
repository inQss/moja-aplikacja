class ProfilesController < ApplicationController
  def show
    @user = Current.user
  end

  def update
    @user = Current.user
    attributes = profile_params
    current_password = attributes.delete(:current_password)

    unless @user.authenticate(current_password)
      @user.errors.add(:base, "Current password is incorrect.")
      return render :show, status: :unprocessable_entity
    end

    if attributes[:password].blank?
      attributes.delete(:password)
      attributes.delete(:password_confirmation)
    end

    if @user.update(attributes)
      redirect_to profile_path, notice: "Your profile has been updated."
    else
      render :show, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.require(:user).permit(
      :email_address,
      :current_password,
      :password,
      :password_confirmation
    )
  end
end
