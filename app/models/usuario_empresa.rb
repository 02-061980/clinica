class UsuarioEmpresa < ApplicationRecord
  belongs_to :usuario
  belongs_to :empresa
end
