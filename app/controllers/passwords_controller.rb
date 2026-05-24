class PasswordsController < ApplicationController
  before_action :authenticate_user!

  def edit
  end

  def update
    if current_user.authenticate(params[:usuario][:current_password])
      if current_user.update(password_params)
        redirect_to root_path, notice: "Contraseña actualizada correctamente"
      else
        render :edit, status: :unprocessable_entity
      end
    else
      current_user.errors.add(:current_password, "es incorrecta")
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def password_params
    params.require(:usuario).permit(:password, :password_confirmation)
  end
end

