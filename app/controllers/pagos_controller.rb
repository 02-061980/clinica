class PagosController < ApplicationController
 # before_action :set_factura
 # before_action :set_factura, only: %i[  edit update destroy ]

    before_action :require_login

  def index
   
    @empresas = current_user.empresas
    @empresas1 = @empresas
 
 
    if params[:empresa_id].present?
       @empresas = Empresa.find(params[:empresa_id])
     end
     
  end

  
  def show
    @pago = Pago.find(params[:id])
  end

  def new
    set_factura
    @pago = @factura.pagos.build
  end

  def edit
    @pago = Pago.find(params[:id])
  end

  def update
    @pago = Pago.find(params[:id])
    respond_to do |format|
      if @pago.update(pago_params)
        format.html { redirect_to @pago, notice: "Pago was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def create
    set_factura
    @pago = @factura.pagos.build(pago_params)

    if @pago.save
      @factura.actualizar_estado!
      redirect_to factura_path(@factura), notice: "Pago registrado correctamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @pago = Pago.find(params[:id])
    @pago.destroy
    
    respond_to do |format|
      format.html { redirect_to pagos_path, status: :see_other, notice: "Pago was successfully destroyed." }
      format.json { head :no_content }
    end
  end 

  private

  def set_pago
    @pago = Pago.find(params[:pago_id])
  end

  def set_factura
    @factura = Factura.find(params[:factura_id])
  end

  def pago_params
    params.require(:pago).permit(:monto, :fecha, :numero)
  end
end


