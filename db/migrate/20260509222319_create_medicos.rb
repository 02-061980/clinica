class CreateMedicos < ActiveRecord::Migration[8.0]
  def change
    create_table :medicos do |t|
      t.string :nombre
      t.string :direccion
      t.string :telefono
      t.string :correo

      t.timestamps
    end
  end
end
