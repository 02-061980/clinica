class Factura < ApplicationRecord
  has_many :pagos, dependent: :destroy
  belongs_to :empresa

  enum :origen, { 'Raúl José': 0, Yottabi: 1 }

  scope :con_empresa_clientede, ->(valor) {
  joins(:empresa).where(empresas: { clientede: valor })
}

  def self._IVA
    12
  end

  def total_pagado
    pagos.sum(:monto)
  end

  def actualizar_estado!
    if total_pagado >= total
      update(estado: 'pagado')
    elsif total_pagado > 0
      update(estado: 'parcial')
    else
      update(estado: 'pendiente')
    end
  end


  def fechaemisionformato
    self.fechaEmis.strftime("%Y/%m/%d")
  end

  def total_sin_iva
    self.total/(1.0+(Factura._IVA/100.0))
  end

  def self.total_sin_iva(empresa)
    Factura.all.select{|f| f.empresa_id == empresa}.sum(&:total_sin_iva)
  end


end
