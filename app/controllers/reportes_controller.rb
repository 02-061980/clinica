class ReportesController < ApplicationController


  def rep1
    @empresas = Empresa.all
    # @facturas = Factura.includes(:empresa).group_by(&:empresa)

    #   @pagos = Pago.all
    if @una_consulta
      @empresas = Empresa.find(@empresa.id)
      #  @pagos  = Empresa.find(@empresa.id).pagos  #funciona sin pasar por facturas porque en el modelo
      # empresas se coloco has_many :pagos, through: :facturas 
    end
    if params[:empresa_id].present?
      @empresas = Empresa.find(params[:empresa_id])
      # @pagos  = Empresa.find(params[:empresa_id]).pagos
    end
  end



  def rep2
  end
end


