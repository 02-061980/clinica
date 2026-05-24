module ApplicationHelper

	  def moneda_gt(valor)
        return "Q.0.00" if valor.nil?
        number_to_currency(valor, unit: "Q.", separator: ".", delimiter: ",")
    end

    def formato_fecha(fecha) 
       return "" if fecha.nil?
       fecha.strftime("%Y/%m/%d")
    end

    def dias_entre_hoy(fecha)
      return nil if fecha.nil?
      (Date.current - fecha.to_date).to_i
    end


  def fl(fecha)
    return "" if fecha.nil?

    fecha.strftime("%d/%m/%Y %H:%M:%S")
  end


  
 
 
  
   
end
