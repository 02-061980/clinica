class Proveedor < ApplicationRecord
  has_many :tratamientos
  validates_presence_of :tipo, :nombre, :direccion, :telefono, :correo
  def self.tipo_hash
    {
      "Farmacia" => 1,
      "Laboratorio" => 2
    }
  end

  def tipo_texto
    Proveedor.tipo_hash.key(self.tipo)
  end
end
