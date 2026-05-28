class RegistrationsController < ApplicationController
  allow_unauthenticated_access

  def new
  end

  def create
    User.transaction do
      user = User.create!(user_params)
      account = Account.create!(name: params[:account_name], contact_email: user.email_address)
      AccountMembership.create!(account: account, user: user, role: :owner)
      start_new_session_for(user)
    end

    redirect_to root_path, notice: "Account created successfully."
  rescue ActiveRecord::RecordInvalid => error
    @error_message = error.record.errors.full_messages.to_sentence
    render :new, status: :unprocessable_entity
  end

  private

  def user_params
    params.permit(:full_name, :email_address, :password, :password_confirmation)
  end
end
