class CreatePacientes < ActiveRecord::Migration[8.0]
  def change
    create_table :pacientes do |t|
      t.string :nombre
      t.string :direccion
      t.string :telefono
      t.string :correo
      t.string :nit
      t.string :cui

      t.timestamps
    end
  end
end
