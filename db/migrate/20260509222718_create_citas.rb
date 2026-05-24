class CreateCitas < ActiveRecord::Migration[8.0]
  def change
    create_table :citas do |t|
      t.integer :paciente_id
      t.integer :medico_id
      t.datetime :fecha
      t.text :diagnostico
      t.integer :cita_id

      t.timestamps
    end
  end
end
