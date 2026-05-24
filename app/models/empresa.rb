class Empresa < ApplicationRecord
  has_many :facturas
#  has_many :usuarios
  has_many :pagos, through: :facturas
  has_many :usuario_empresas
  has_many :usuarios, through: :usuario_empresas

  default_scope { order(nombre: :asc) }
  
  #scope :excluyendo_ids, ->(ids) { where.not(id: ids) }
  #default_scope { where.not(id: [99, 88]) }

  enum :clientede, { 'Raúl José': 0, Yottabi: 1 }
end
