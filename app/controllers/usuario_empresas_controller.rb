# app/controllers/usuario_empresas_controller.rb
class UsuarioEmpresasController < ApplicationController
  def new
    @usuario_empresa = UsuarioEmpresa.new
  end

  def create
    @usuario_empresa = UsuarioEmpresa.new(usuario_empresa_params)
    if @usuario_empresa.save
      redirect_to root_path, notice: "Relación creada correctamente"
    else
      render :new
    end
  end

  private

  def usuario_empresa_params
    params.require(:usuario_empresa).permit(:usuario_id, :empresa_id)
   # params.require(:usuario).permit(:nombre, empresa_ids: [])
  end
end
