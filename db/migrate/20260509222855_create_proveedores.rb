class CreateProveedores < ActiveRecord::Migration[8.0]
  def change
    create_table :proveedores do |t|
      t.integer :tipo
      t.string :nombre
      t.string :direccion
      t.string :telefono
      t.string :correo

      t.timestamps
    end
  end
end
