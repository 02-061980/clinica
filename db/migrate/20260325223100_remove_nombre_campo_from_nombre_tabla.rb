class RemoveNombreCampoFromNombreTabla < ActiveRecord::Migration[8.0]
  def change
    remove_column :usuarios, :empresa_id, :integer
  end
end
