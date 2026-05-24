class Medico < ApplicationRecord
  has_many :citas
  validates_presence_of :nombre, :telefono, :correo
end
