class AddcolEmpresas < ActiveRecord::Migration[8.0]
  def change
   add_column :empresas, :clientede, :integer
  end
end
