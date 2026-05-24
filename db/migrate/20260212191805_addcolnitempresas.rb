class Addcolnitempresas < ActiveRecord::Migration[8.0]
  def change
   add_column :empresas, :nit, :string
  end
end
