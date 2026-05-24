class CreateTratamientos < ActiveRecord::Migration[8.0]
  def change
    create_table :tratamientos do |t|
      t.integer :cita_id
      t.integer :proveedor_id

      t.timestamps
    end
  end
end
