class Paciente < ApplicationRecord
  has_many :citas
  validates_presence_of :nombre, :direccion,  :telefono, :correo, :nit, :cui
end
