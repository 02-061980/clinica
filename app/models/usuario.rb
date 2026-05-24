class Usuario < ApplicationRecord
 
  has_secure_password
  has_many :usuario_empresas
  has_many :empresas, through: :usuario_empresas


  validates :password, length: { minimum: 6 }, allow_nil: true
  validate :new_password_cannot_be_same_as_old

def self.actualizar_fecha
  fecha_maxima = [
    Pago.maximum(:created_at),
    Pago.maximum(:updated_at),
    Factura.maximum(:created_at),
    Factura.maximum(:updated_at)
  ].compact.max

   return fecha_maxima
end
  

private

    def new_password_cannot_be_same_as_old
      if password_digest_changed? && BCrypt::Password.new(password_digest_was) == password
        errors.add(:password, "no puede ser igual a la contraseña anterior")
      end
end


end

