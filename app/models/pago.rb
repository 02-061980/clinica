class Pago < ApplicationRecord
  belongs_to :factura
  has_one :empresa, through: :factura

  validates :monto, presence: true, numericality: { greater_than: 0 }
  validates :fecha, presence: true
#  validate :monto_no_excede_total_factura

=begin  
  def fecha_formateada
    fecha.strftime("%d-%m-%Y") if fecha.present?
  end
=end

   def fecha_formateada
    fecha_formato = "#{fecha.day.to_s.rjust(2, '0')}-#{fecha.month.to_s.rjust(2, '0')}-#{fecha.year}"
   end


  def fechaformato
    self.fecha.strftime("%Y/%m/%d")
  end


  private

  def monto_no_excede_total_factura
    if factura.present?
      total_actual = factura.total_pagado
      if total_actual + monto.to_d > factura.total
        errors.add(:monto, "excede el saldo pendiente de la factura (#{factura.total - total_actual})")
      end
    end
  end
end


