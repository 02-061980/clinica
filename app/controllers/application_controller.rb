# app/controllers/application_controller.rb
class ApplicationController < ActionController::Base
  helper_method :current_user, :current_company
  #before_action :params_login 
  #before_action :guardar_fecha

  def current_user 
    @current_user ||= Usuario.find_by(id: session[:user_id])
  end

  def guardarx_fecha
  fecha_maxima = [
    Pago.maximum(:created_at),
    Pago.maximum(:updated_at),
    Factura.maximum(:created_at),
    Factura.maximum(:updated_at)
  ].compact.max

  session[:fecha_maxima] = fecha_maxima
end

# Filters added to this controller apply to all controllers in the application.
# Likewise, all the methods added will be available for all controllers.

class ApplicationController < ActionController::Base
  helper_method :session_usuario
# ******************
#around_filter :you_dont_have_bloody_clue 
around_action :you_dont_have_bloody_clue
# ******************

   helper :all # include all helpers, all the time
   protect_from_forgery # See ActionController::RequestForgeryProtection for details

#************************
   #before_filter :bitacora
   before_action :bitacora
#************************
   # Scrub sensitive parameters from your log
#************************
   #filter_parameter_logging :password
 Rails.application.config.filter_parameters += [:password]
#************************
def session_usuario
  Usuario.find(session[:usuario_id])
end

   def bitacora
    if params[:action]=="destroy" or params[:action]=="update"
        logger.info "En la bitacora *********************"+$cambios.to_json
    end
    if params[:action]=="destroy" or params[:action]=="update" or params[:action]=="impresion" or params[:action]=="create" or params[:action]=="logon"
        accion_actual=params[:controller].camelize+","+params[:action]
       flash[:ubicacion]=accion_actual
       parametros=params.to_yaml.to_s
       parametros.gsub!("!map:HashWithIndifferentAccess","")
       parametros.gsub!(/authenticity_token: ([a-z]|[A-Z]|[0-9]|=)+/,"")
       @bitacora=Bitacora.new
       @bitacora.usuario_id=session_usuario rescue nil
  
       @bitacora.ip = request.remote_ip
       @bitacora.controlador=params[:controller].camelize
       @bitacora.accion=params[:action].to_s
       @bitacora.elemento=params[:id]
       @bitacora.parametros=parametros
       @bitacora.save
      if !session_usuario.nil?
      session_usuario.accion=@bitacora.id
       # Usuario.session_usuario.accion=@bitacora.id
      end
       accion="<br/><br/>Usuario: "+(session_usuario.usu rescue nil).to_s+"<br/> IP: "+@bitacora.ip+"<br/><br/> Parámetros: "+parametros.gsub(/\n/, '<br/>')+"<br>CAMBIOS "+(session_usuario.accion.to_json rescue "")
  #    Correo.deliver_notificacion(accion) if params[:action]=="destroy" or params[:action]=="update"
      end
   end

##
protected

  def you_dont_have_bloody_clue
    klasses = [ActiveRecord::Base, ActiveRecord::Base.class]
    methods = ["session", "cookies", "params", "request"]

    methods.each do |shenanigan|
      oops = instance_variable_get(:"@_#{shenanigan}") 

      klasses.each do |klass|
        klass.send(:define_method, shenanigan, proc { oops })
      end
    end

    yield

    methods.each do |shenanigan|      
      klasses.each do |klass|
        klass.send :remove_method, shenanigan
      end
    end

  end
##

end

  def current_company
    @current_company ||= Empresa.find_by(id: session[:company_id])
  end

  def authenticate_user!
    redirect_to login_path, alert: "Debes iniciar sesión" unless current_user
  end

  def admin
    @admini ||= 99
  end

  def una_consulta
    @una_consultai ||= session[:company_id]
  end

  def todas_consulta
    @todas_consultai ||= 88
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Debes iniciar session"
    end
  end

  def params_login
    ubicacion_actual=params[:controller].to_s+","+params[:action]
# "****************************ubicacion***********"   
# ubicacion_actual   
#    logger.info ubicacion_actual
#    logger.info "*****************************************************"
    return true if ubicacion_actual=="sessions,new"
    return true if ubicacion_actual=="sessions,create"

    redirect_to "/" if current_user.nil?

    @empresa = current_company
    return true if @empresa.nil?
    if @empresa.id == admin
      @admin = @empresa.id
    else
      if @empresa.id == todas_consulta
        @todas_consulta = @empresa.id
      else
        @una_consulta = @empresa.id
      end
    end

  #  puts ubicacion_actual

    if current_user.permisos.to_s.include? ubicacion_actual
      session[:usuario_id]=current_user.id
      return true
    else
      session[:company_id]=nil
      redirect_to "/"
    end

  end
end

