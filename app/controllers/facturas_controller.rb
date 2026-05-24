class FacturasController < ApplicationController
  #before_action :set_factura, only: [:show]
  before_action :set_factura, only: %i[ show edit update destroy ]
  before_action :require_login
#  before_action :params_login

  def index
    @empresas = Empresa.all 
    @facturas = Factura.all

    if @una_consulta.present?
     # @facturas = Empresa.find(@empresa.id).facturas.order(:fechaEmis).group_by(&:empresa)
      @facturas = Empresa.find(@empresa.id).facturas
      @empresas = Empresa.find(@empresa.id)
    end
    if params[:empresa_id].present?
      @empresas = Empresa.find(params[:empresa_id])
      @facturas = Empresa.find(params[:empresa_id]).facturas
    end
  end 

def indexy
 
    @empresas = current_user.empresas
    @empresas1 = @empresas
    if params[:empresa_id]
      @empresas=Empresa.find(params[:empresa_id])
    end
    @facturas = Factura.where(empresa: @empresas)


    
end

  def pendientes
     
    @empresas = current_user.empresas
  

    @facturas = Factura.where(empresa: @empresas, estado: ['pendiente', 'parcial'])

    if @una_consulta.present?
      @facturas = Factura.where(empresa: @empresas, estado: ['pendiente', 'parcial'])
    end 
    if params[:empresa_id].present?
      @facturas = Empresa.find(params[:empresa_id]).facturas.where(estado: ["pendiente", "parcial"])
    end
    @total_pagos_parciales = @facturas.joins(:pagos).sum('pagos.monto')
    @total_pendiente = @facturas.sum(:total) - @total_pagos_parciales
    @total_iva = @total_pendiente*0.12/1.12
 end

 def pendientesy
      @ope = params[:op]
      @empresas = Empresa.where(clientede: params[:op])
     # @facturas = Factura.where(estado: ["pendiente", "parcial"])
       @facturas = Factura.con_empresa_clientede(params[:op])
                   .where(estado: ["pendiente", "parcial"])

     # @facturas = Empresa.where(clientede: params[:op]).facturas.where(estado: ["pendiente", "parcial"])
    

    if @una_consulta.present?
      @facturas = Empresa.find(@empresa.id).facturas.where(estado: ["pendiente", "parcial"])
      @facturas = Factura.con_empresa_clientede(params[:op])
                   .where(estado: ["pendiente", "parcial"])
 
    end 

    if params[:empresa_id].present?
      @facturas = Empresa.find(params[:empresa_id]).facturas.where(estado: ["pendiente", "parcial"])
     # @facturas = Factura.con_empresa_clientede(params[:op])
      #             .where(estado: ["pendiente", "parcial"])
    end
    @total_pagos_parciales = @facturas.joins(:pagos).sum('pagos.monto')
    @total_pendiente = @facturas.sum(:total) - @total_pagos_parciales
    @total_iva = @total_pendiente*0.12/1.12
 end

  def show
  end
  #
  # GET /facturas/new
  def new
    @factura = Factura.new
    @empresas = current_user.empresas.order(nombre: :asc)
  end

  def create
    @factura = Factura.new(factura_params)

    respond_to do |format|
      if @factura.save
        format.html { redirect_to @factura, notice: "Factura was successfully created." }
        format.json { render :show, status: :created, location: @factura }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @factura.errors, status: :unprocessable_entity }
      end
    end
  end

  # GET /facturas/1/edit
  def edit
  end

  # DELETE /facturas/1 or /facturas/1.json
  def destroy
    @factura.destroy!

    respond_to do |format|
      format.html { redirect_to facturas_path, status: :see_other, notice: "Factura was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  # PATCH/PUT /facturas/1 or /facturas/1.json
  def update
    respond_to do |format|
      if @factura.update(factura_params)
        format.html { redirect_to @factura, notice: "Factura was successfully updated." }
        format.json { render :show, status: :ok, location: @factura }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @factura.errors, status: :unprocessable_entity }
      end
    end
  end

  private

  def set_factura
    @factura = Factura.find(params[:id])
  end

  def factura_params
      params.require(:factura).permit(:cliente, :total, :estado, :descripcion, :numero, :fechaEmis, :empresa_id, :origen)
  end
end

