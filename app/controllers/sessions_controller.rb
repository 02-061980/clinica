class SessionsController < ApplicationController
  def new
   current_user = nil 
  end

  def create
    user = Usuario.find_by(email: params[:email]) 
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      session[:fecha_maxima] = Usuario.actualizar_fecha
      #redirect_to empresas_path, notice: "Bienvenido, #{user.nombre}"
      redirect_to '/menu/menu', notice: "Bienvenido, #{user.nombre}"

    else
      flash.now[:alert] = "Email o contraseña incorrectos"
      render :new
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Sesión cerrada"
    #reset_session
  end
end
