class CreateUsuarioEmpresas < ActiveRecord::Migration[8.0]
  def change
    create_table :usuario_empresas do |t|
      t.references :usuario, null: false, foreign_key: true
      t.references :empresa, null: false, foreign_key: true
      t.string :rol

      t.timestamps
    end
  end
end
