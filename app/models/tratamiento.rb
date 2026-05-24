class Tratamiento < ApplicationRecord
  belongs_to :proveedor
  belongs_to :cita
end
